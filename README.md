# 🖥️ Automated Server Setup & Monitoring

![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black) ![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white) ![DevOps](https://img.shields.io/badge/DevOps-Learning-blue?style=for-the-badge)

> 🏷️ **GitOps Learning Project** — part of my hands-on DevOps & GitOps learning journey. Starter code only: no secrets, no production deployment.

Automate the boring parts of running a Linux server: baseline setup, health checks, log watching, and simple threshold alerts — all in readable Bash you can run, read, and extend.

## ✨ Features
- 🚀 **One-command setup** — updates packages and installs common tools (`scripts/setup-server.sh`)
- ❤️ **Health checks** — CPU, memory, disk, and uptime at a glance (`scripts/health-check.sh`)
- 📜 **Log monitoring** — scan system logs for errors (`scripts/monitor-logs.sh`)
- 🔔 **Threshold alerts** — warn when disk or memory usage crosses a limit
- 🧩 **Modular scripts** — each script does one job and is safe to re-run

## 🏗️ How it works
```mermaid
flowchart LR
    A[setup-server.sh] --> B[Baseline server]
    B --> C[health-check.sh]
    B --> D[monitor-logs.sh]
    C --> E{Threshold exceeded?}
    D --> E
    E -- Yes --> F[Alert message]
    E -- No --> G[All healthy ✅]
```

## 🚀 Quick start
```bash
chmod +x scripts/*.sh
./scripts/health-check.sh        # check CPU / memory / disk
./scripts/monitor-logs.sh        # look for recent errors
sudo ./scripts/setup-server.sh   # optional: baseline setup on a test VM
```

## 📁 Project structure
```text
.
├── scripts/
│   ├── setup-server.sh    # baseline packages & tools
│   ├── health-check.sh    # CPU, memory, disk, uptime
│   └── monitor-logs.sh    # error scan of system logs
└── README.md
```

## 🗺️ Roadmap
- [ ] Cron / systemd-timer scheduling examples
- [ ] Slack / email alert hooks (via environment variables, never hard-coded)
- [ ] Prometheus node_exporter + Grafana dashboard
- [ ] Ansible version of the same setup

## 🔐 Safety notes
No credentials or secrets are stored in this repo. Review any script before running it with `sudo`, and test on a VM first.

---
Built by [Mahesh Potdar (@Maahesh24)](https://github.com/Maahesh24) · ⭐ Star if it helps your DevOps journey!
