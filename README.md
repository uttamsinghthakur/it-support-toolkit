# IT Support Toolkit

Small, safe diagnostic scripts for everyday IT support work on Windows and
Linux. They only **read** system information — nothing is changed or deleted.

## Scripts

| Script | Platform | What it collects |
|--------|----------|------------------|
| `scripts/windows-diagnostics.ps1` | Windows PowerShell | OS, CPU/RAM, disk, network, top processes |
| `scripts/linux-diagnostics.sh` | Linux Bash | OS, CPU/RAM, disk, network, top processes |

## Usage

Windows (PowerShell):
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows-diagnostics.ps1
```

Linux:
```bash
bash scripts/linux-diagnostics.sh
```

Each script prints a plain-text report you can paste into a support ticket.

## Safety
- Read-only commands only
- No passwords, keys, or personal files are collected
- Review the script before running it on a user's machine

## License
MIT
