# Copy this file to config.ps1 (same folder) and fill in your own values. config.ps1 is ignored by git.

# The server you rent (any Linux server with Ubuntu 22.04 or newer, a public IP address, ports 22, 80 and 443 open).
$ServerAddress = '203.0.113.10'          # its public IP address (this one is a documentation example)
$ServerUser    = 'ubuntu'                # the user you log in with over ssh
$KeyFile       = "$HOME\.ssh\id_ed25519" # your private ssh key for that server. Keep it OUTSIDE this repository.

# Your domain name, with no https:// and no path, once its DNS "A" record points at the server. Leave empty to use the IP address.
$Domain = ''                              # for example 'prices.example.com'
