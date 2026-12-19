# Linux Fundamentals Project
## What I did
- 4-page static site (Docker + Nginx)
- 3 bash scripts + cron jobs (backup, health, log)
- SSH hardening, UFW firewall, login monitoring
- Lynis installed for auditing
## How to run
docker build -t mysite . && docker run -p 8080:80 mysite
## Hardening
- SSH: PermitRootLogin no, PasswordAuthentication no (key login)
- UFW: deny incoming, allow only 22 and 80
- Automatic security updates enabled
- Scripts permission 750, no secrets in repo
