# oss-audit-24BAI10637

**Open Source Audit — Capstone Project**
**Course:** Open Source Software | VITyarthi
**Student:** Swasti Pandey
**Registration Number:** 24BAI10637
**Software Chosen:** Python (PSF Licence)

---

## Repository Contents

| File | Description |
|------|-------------|
| `script1_system_identity.sh` | Displays a system welcome screen with kernel, user, uptime, distro, and OS licence info |
| `script2_package_inspector.sh` | Checks if Python is installed, shows version/metadata, prints philosophy note via case statement |
| `script3_disk_auditor.sh` | Audits key system directories for permissions, ownership, and disk usage; also checks Python lib dirs |
| `script4_log_analyzer.sh` | Reads a log file line by line, counts keyword matches, prints last 5 matching lines; includes retry logic |
| `script5_manifesto_generator.sh` | Interactively generates a personalised open-source philosophy manifesto and saves it to a .txt file |
| `README.md` | This file |

---

## How to Run Each Script on Linux

### Prerequisites

- A Linux system (Ubuntu, Fedora, Arch, or any major distro)
- Bash shell (default on all Linux systems)
- Python 3 installed (`python3 --version` to verify)

### Make all scripts executable

```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

---

### Script 1 — System Identity Report

**What it does:** Displays a formatted welcome screen showing the Linux distro, kernel version, logged-in user, home directory, uptime, current date/time, and OS licence.

**Dependencies:** `uname`, `whoami`, `uptime`, `date`, `/etc/os-release` — all standard on any Linux system.

```bash
./script1_system_identity.sh
```

---

### Script 2 — FOSS Package Inspector

**What it does:** Checks if `python3` is installed, displays its version and package manager metadata, then prints a philosophy note using a `case` statement.

**Dependencies:** `python3`, and either `rpm` (RHEL/Fedora) or `dpkg` (Ubuntu/Debian).

```bash
./script2_package_inspector.sh
```

---

### Script 3 — Disk and Permission Auditor

**What it does:** Loops through `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, and `/usr/lib`, printing each directory's permissions, owner, and disk usage. Then checks for Python-specific library directories.

**Dependencies:** `ls`, `du`, `awk`, `cut` — all standard.

```bash
./script3_disk_auditor.sh
```

> Note: `du` on `/var/log` or `/home` may require `sudo` to read all subdirectories.
> Run `sudo ./script3_disk_auditor.sh` if you see permission errors.

---

### Script 4 — Log File Analyzer

**What it does:** Reads a log file line by line, counts how many lines contain a keyword, and prints the last 5 matching lines. Includes a retry loop if the file is empty.

**Dependencies:** `grep`, `tail` — standard.

**Usage:**
```bash
./script4_log_analyzer.sh <logfile> [keyword]
```

**Examples:**
```bash
# Search for 'error' in syslog (Ubuntu)
./script4_log_analyzer.sh /var/log/syslog error

# Search for 'warning' in system messages (Fedora/RHEL)
./script4_log_analyzer.sh /var/log/messages warning

# Search for 'python' in any log file
./script4_log_analyzer.sh /var/log/syslog python
```

---

### Script 5 — Open Source Manifesto Generator

**What it does:** Asks you three questions interactively, then composes a personalised open-source philosophy paragraph and saves it to `manifesto_<username>.txt`.

**Dependencies:** `date`, `whoami` — standard.

```bash
./script5_manifesto_generator.sh
```

When prompted, type your answers and press Enter. The manifesto will be printed to the screen and saved to a file in the current directory.

---

## Notes

- All scripts were written for **bash** and tested on Ubuntu 22.04 LTS with Python 3.11.
- Scripts use only standard POSIX/GNU tools — no third-party dependencies required.
- Each script includes inline comments explaining every non-obvious section.
- If running on a system without `rpm` or `dpkg`, Script 2 will fall back to the `python3 --version` output.
