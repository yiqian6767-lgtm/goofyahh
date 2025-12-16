# Debian Web Terminal on Northflank


## Build & Deploy
1. Push this repo to GitHub/GitLab.
2. Create a **Combined Service** on Northflank.
3. Build type: **Dockerfile**.
4. Port: **8080 / HTTP** (public only if protected).


## Persistent Storage
- Add a **Volume** in Northflank.
- Mount path: `/data`
- Size: free-tier compatible


## Security (Required)
- Enable **Basic HTTP Auth** or IP allowlist on the exposed port.
- Do NOT expose unauthenticated shell publicly.


## Optional Tools (Manual)
Inside the terminal:
```bash
sudo /opt/tools/install-hydra.sh
sudo /opt/tools/install-rockyou.sh
