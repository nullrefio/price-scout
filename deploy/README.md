# Deploying Price Scout: a starting point

These files put the API on a single rented Linux server with Docker: PostgreSQL, the API, and a web server (Caddy) that gets its own HTTPS certificate. They are a **template**. They hold no real addresses, keys or passwords, and they do the minimum so you can read every line. The maintainer keeps a fuller private set (more sites, backups, a database allow-list) that is not published.

## What you need

- A Linux server (Ubuntu 22.04 or newer) with a public IP address and ports 22, 80 and 443 open. Any small cloud server works; 2 GB of memory is enough to start.
- An ssh key pair, with the public half installed on the server. Keep the private key **outside** this repository.
- A domain name with an "A" record pointing at the server. Strongly advised: the phone app only accepts HTTPS addresses in release builds, and Caddy makes the certificate for a domain on its own.
- On your PC: Windows PowerShell 5.1 or newer (or PowerShell 7), the .NET 10 SDK, and the `ssh` and `scp` commands (Git for Windows has them).

## Steps

1. Copy `config.example.ps1` to `config.ps1` and fill in the server address, user, key path and domain. `config.ps1` is ignored by git.
2. From this folder, run `.\deploy.ps1 -Setup`. It installs Docker on the server and creates `~/inflation/.env` there with new random secrets.
3. (Optional) To read price labels with Claude, edit `~/inflation/.env` on the server and put your key after `ANTHROPIC_API_KEY=`. Then run `.\deploy.ps1` again.
4. Run `.\deploy.ps1`. It builds the API on your PC, uploads it, creates the database, and starts everything.
5. Open `https://<your domain>/api/v1/version`. If it answers, the server is running.
6. Build the phone app with your address, for example `flutter build apk --release --dart-define=API_BASE_URL=https://<your domain>`, and sign it with your own key.

## Rules that keep it safe

- **Secrets live only on the server** (`~/inflation/.env`) and in `config.ps1` on your PC. Never put a password, token or key in a file in this repository, and never commit `config.ps1` or `.env`.
- The database has no published port: only the API can reach it. If you open it to your own PC later, restrict the firewall to your own address.
- **Back up `~/inflation/.env`.** The database password is in it; the database volume (`pgdata`) is not backed up by these files.
- Keep the server updated (`sudo apt update && sudo apt upgrade`) and consider a firewall that allows only ports 22, 80 and 443.

## What is not here

A separate admin dashboard, the marketing site, store import, database backups and the Android download page. Add them when the basics work; each is another service in `docker-compose.yml` and a block in the `Caddyfile`.
