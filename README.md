# SysAdmin Starter Pack

A Bash script that automates the setup of a basic DevOps project folder structure, including directory creation, file initialization, and permission management.

## Project Structure

```
devops_challenge/
├── configs/
│   └── app.conf
├── logs/
│   └── system.log
├── scripts/
│   └── backup.sh
└── setup_environment.sh
```

## What the Script Does

1. **Creates directories** — `logs/`, `configs/`, `scripts/`
2. **Creates and populates files** — adds sample content to each file
3. **Sets permissions** according to requirements:
   | File | Permission | Mode |
   |------|-----------|------|
   | `logs/system.log` | `rw-r--r--` | 644 |
   | `configs/app.conf` | `r--r--r--` | 444 |
   | `scripts/backup.sh` | `rwxr-xr-x` | 755 |
4. **Displays** the directory structure and permissions overview
5. **Handles reruns gracefully** — skips creation if directories/files already exist

## Usage

```bash
# Clone the repo and navigate to the challenge folder
cd devops_challenge

# Make the script executable
chmod +x setup_environment.sh

# Run the script
./setup_environment.sh
```

## Script Behavior on Rerun

If the directories already exist, the script prints a message instead of recreating them:

```
Directory already exists: logs
Directory already exists: configs
Directory already exists: scripts
```

## Screenshots

### First Run — Directories and files created

![First Run](screenshoots/2.png)

### Second Run — Existing directories detected gracefully

![Second Run](screenshoots/3.png)

### Script Source

![Script Source](screenshoots/1.png)