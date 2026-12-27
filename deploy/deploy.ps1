<#
.SYNOPSIS
  Builds the API on this PC and puts it on your server. Run it from the repository's deploy folder.
.EXAMPLE
  .\deploy.ps1 -Setup     # the first time: installs Docker and writes the server's secrets
  .\deploy.ps1            # every time after that: build, upload, migrate, restart
#>
param([switch]$Setup)
$ErrorActionPreference = 'Stop'

$config = Join-Path $PSScriptRoot 'config.ps1'
if (-not (Test-Path $config)) { throw "Copy config.example.ps1 to config.ps1 and fill it in first." }
. $config
if ($ServerAddress -like '203.0.113.*') { throw "config.ps1 still has the example server address." }
if (-not (Test-Path $KeyFile)) { throw "The ssh key '$KeyFile' does not exist. Fix `$KeyFile in config.ps1." }

$site = if ($Domain) { $Domain } else { $ServerAddress }
$target = "$ServerUser@$ServerAddress"
$sshArgs = @('-i', $KeyFile, '-o', 'BatchMode=yes', '-o', 'StrictHostKeyChecking=accept-new')
$out = Join-Path $PSScriptRoot 'out'
$src = Join-Path (Split-Path $PSScriptRoot -Parent) 'src'

function Run([string]$What, [scriptblock]$Command) {
    Write-Host "== $What" -ForegroundColor Cyan
    & $Command
    if ($LASTEXITCODE -ne 0) { throw "Failed: $What (exit code $LASTEXITCODE)" }
}
function Remote([string]$What, [string]$Command) { Run $What { ssh @sshArgs $target $Command } }
function Upload([string]$Local, [string]$RemoteFolder) {
    Run "upload $Local" { scp @sshArgs -r $Local "${target}:$RemoteFolder" }
}

if ($Setup) {
    Upload (Join-Path $PSScriptRoot 'server-setup.sh') '~/server-setup.sh'
    Remote 'prepare the server' "bash ~/server-setup.sh $site"
}

# Build the API and the database tool for Linux, on this PC.
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
foreach ($p in @(@('Nullref.Inflation.RestApi', 'api'), @('Nullref.Inflation.DataStorage.Migrations', 'migrations'))) {
    Run "publish $($p[0])" { dotnet publish (Join-Path $src $p[0]) -c Release -r linux-x64 --self-contained false -o (Join-Path $out $p[1]) --nologo -v quiet }
    # Never ship settings meant for your own PC.
    Get-ChildItem (Join-Path $out $p[1]) -Recurse -File -Filter 'appsettings.*evelopment*.json' | Remove-Item -Force
}

Remote 'make the folder' 'mkdir -p ~/inflation'
foreach ($f in 'docker-compose.yml', 'Caddyfile', 'Dockerfile.api', 'Dockerfile.migrations') {
    Upload (Join-Path $PSScriptRoot $f) '~/inflation/'
}
# Uploading a whole folder puts it at ~/inflation/<name>, so remove the old one first.
Remote 'clear the old build' 'rm -rf ~/inflation/api ~/inflation/migrations'
Upload (Join-Path $out 'api') '~/inflation/'
Upload (Join-Path $out 'migrations') '~/inflation/'

Remote 'start the database' 'cd ~/inflation && sudo docker compose up -d postgres'
Remote 'apply database changes' 'cd ~/inflation && sudo docker compose --profile tools run --rm --build migrate'
Remote 'start the API and the web server' 'cd ~/inflation && sudo docker compose up -d --build api proxy'

Write-Host "Done. Try: https://$site/api/v1/version" -ForegroundColor Green
