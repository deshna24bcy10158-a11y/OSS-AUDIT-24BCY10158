# oss-audit-24BCY10158

## The Open Source Audit — Git
### VITyarthi | Open Source Software (OSS NGMC Course)

---

| Field | Details |
|-------|---------|
| **Student Name** | Deshna Jain |
| **Registration Number** | 24BCY10158 |
| **Course** | Open Source Software |
| **Chosen Software** | Git — Distributed Version Control System |
| **License (Git)** | GNU General Public License v2 (GPL v2) |
| **Units Covered** | Units 1 – 5 |

---

## Repository Contents

```
oss-audit-24BCY10158/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_permission_auditor.sh
├── script4_log_analyzer.sh
├── script5_manifesto_generator.sh
└── OSS_Capstone_Report_DeshnaJain_24BCY10158.pdf
```

---

## About the Software: Git

Git is a free, distributed version control system created by **Linus Torvalds** in April 2005. It was built in direct response to the revocation of the free licence for BitKeeper — a proprietary tool the Linux kernel project had been using. Torvalds needed a version control system that was fast, decentralised, and — critically — **free as in freedom**, so that no vendor could ever take it away from the community.

Git is licensed under the **GNU General Public License v2**, which means anyone can use, study, modify, and redistribute it, provided any distributed modifications are also released under the GPL v2. Today, Git is the universal standard for software version control, used by individuals, enterprises, governments, and the largest technology companies on earth.

---

## Script Descriptions

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Produces a welcome-screen-style identity card for the Linux system. Displays the distribution name, kernel version, logged-in user, home directory, uptime, current date/time, and the open-source licence governing the OS.

**Shell concepts used:** variables, command substitution `$()`, case statement, `echo` formatting, sourcing `/etc/os-release`.

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether Git (or any named package) is installed on the system. Detects the package manager (rpm or dpkg), retrieves version and licence information, and uses a case statement to print a philosophy note about several major FOSS packages.

**Shell concepts used:** if-then-else, case statement, `rpm -qi`, `dpkg -s`, pipe with `grep`, `command -v`.

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_permission_auditor.sh`

Loops through a list of important system directories and reports the permissions, ownership, and disk usage of each. A second section specifically audits Git's configuration paths (`/etc/gitconfig`, `~/.gitconfig`, `/usr/share/git-core`).

**Shell concepts used:** for loop, arrays, `ls -ld`, `awk`, `du -sh`, `cut`, `-d`/`-e` file tests.

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts occurrences of a keyword (default: `error`), and prints a summary with the last five matching lines. Includes a do-while-style retry loop for empty files and validates command-line arguments.

**Shell concepts used:** `$1`/`$2` positional arguments, while-read loop, if-then, counter variables, `grep -iq`, `tail`.

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Interactively asks the user three questions and generates a personalised open-source philosophy statement. Saves the manifesto to a `.txt` file named after the current user. Demonstrates the alias concept via a shell function.

**Shell concepts used:** `read -p`, string concatenation, file redirection (`>` and `>>`), `date`, function as alias equivalent, `$(whoami)`.

---

## How to Run the Scripts on Linux

### Prerequisites

- A Linux system (Ubuntu, Fedora, Debian, Arch, or similar)
- Bash shell (version 4+)
- Git installed: `sudo apt install git` or `sudo dnf install git`

### Step 1 — Clone the Repository

```bash
git clone https://github.com/<your-username>/oss-audit-24BCY10158.git
cd oss-audit-24BCY10158
```

### Step 2 — Make Scripts Executable

```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run Each Script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```
No arguments required. Outputs system information to the terminal.

---

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```
No arguments required. Inspects the `git` package by default.

---

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_permission_auditor.sh
```
No arguments required. Audits standard system directories and Git-specific paths.

---

**Script 4 — Log File Analyzer**
```bash
# Basic usage — search for 'error' (default keyword)
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On Fedora/RHEL (different log path)
./script4_log_analyzer.sh /var/log/messages error

# With a Git log file
./script4_log_analyzer.sh .git/logs/HEAD checkout
```

---

**Script 5 — Manifesto Generator**
```bash
./script5_manifesto_generator.sh
```
Interactive — the script will prompt you for three answers. The manifesto is saved to `manifesto_<yourusername>.txt` in the current directory.

---

## Dependencies

| Tool | Purpose | Install |
|------|---------|---------|
| `bash` | Run all scripts | Pre-installed on all Linux systems |
| `git` | Script 2 & 3 inspect Git | `sudo apt install git` |
| `rpm` or `dpkg` | Script 2 package info | Pre-installed on respective distros |
| `du`, `ls`, `awk`, `cut` | Script 3 directory audit | Part of GNU coreutils (pre-installed) |
| `grep`, `tail` | Script 4 log analysis | Part of GNU coreutils (pre-installed) |
| `uname`, `whoami`, `hostname`, `uptime`, `date` | Script 1 & 5 | Part of GNU coreutils (pre-installed) |

All dependencies are open-source tools that come pre-installed on standard Linux distributions.

---

## Project Report

The full project report (`OSS_Capstone_Report_DeshnaJain_24BCY10158.pdf`) covers:

- **Part A** — Origin story of Git, GPL v2 licence analysis, and ethics of open source
- **Part B** — Git's Linux footprint: installation, directories, permissions, service management
- **Part C** — The FOSS ecosystem: dependencies, projects enabled, community governance
- **Part D** — Critical comparison of Git vs Perforce Helix Core (proprietary alternative)
- **Shell Scripts** — Documentation for all five scripts with code and concept explanations

---

## Academic Integrity

All written content in the report is original and in my own words. Scripts are written and understood by me. Code sources and references are cited in the report's References section.

---

*Submitted for the Open Source Software (OSS NGMC) Capstone Project | VITyarthi*
