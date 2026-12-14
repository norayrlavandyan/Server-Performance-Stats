# Roadmap Tasks & Practice

In this repository, I consistently work through practical tasks from my learning **roadmap**, building hands-on proficiency step by step across **Linux**, **Bash scripting**, **system utilities**, and **Git/GitHub** workflows.

My focus goes beyond simply getting code to run—I aim to understand how systems behave under the hood, anticipate errors and edge cases, and write clean, predictable, and reliable solutions.

## Learning Roadmap Links
- Main Roadmap Hub: [roadmap.sh](https://roadmap.sh/)
- Project URL: [roadmap.sh](https://roadmap.sh/projects/log-archive-tool)
- Linux Roadmap: [roadmap.sh/linux](https://roadmap.sh/linux)
- Bash Scripting Roadmap: [roadmap.sh/bash](https://roadmap.sh/bash)
- DevOps Roadmap: [roadmap.sh/devops](https://roadmap.sh/devops)

*(Փոխեք կամ թողեք միայն այն հղումները, որոնք համապատասխանում են ձեր կոնկրետ roadmap-ին։)*

## Key Areas of Focus
- **Safe, well-structured Bash scripts:** validating inputs and directories, handling errors properly, and writing resilient automation.
- **System environment and log management:** working with real system directories, file permissions, and archiving workflows.
- **Version control discipline:** managing Git branches, resolving remote sync issues, securing authentication, and maintaining clear documentation.

## What I Have Covered So Far
- **Log Archiving Bash Script:** validates argument count (`$# -ne 1`) and directory existence (`[ ! -d "$SRC" ]`), creates `.tar.gz` archives in `$HOME/roadmap_projects/archives/`, logs runs to `archive.log`, and includes safety checks (`set -u`, `mkdir -p` check, `stderr` redirection).
- **GitHub Personal Access Tokens (PAT):** tokens remain usable until expiration or revocation, their raw value is shown only once at creation, and earlier tokens may reside under **Fine-grained tokens**.
