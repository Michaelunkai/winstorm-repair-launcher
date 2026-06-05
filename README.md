# Win STORM Repair Launcher

PowerShell 5 launcher for Carifred Win STORM, a Windows repair and maintenance toolkit.

The runner downloads the vendor ZIP from Carifred, validates that the download is a ZIP archive, extracts it into the current user's local app data, verifies the executable signature status, launches the 64-bit executable on 64-bit Windows, and confirms the process is still running after launch.

## Usage

Run from Windows PowerShell 5:

```powershell
C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -File "F:\study\Windows\System\Administration\Maintenance\Repair\PowerShell\Automation\winstorm-repair-launcher\launch-winstorm.ps1"
```

Direct runner:

```powershell
C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -File "F:\study\Windows\System\Administration\Maintenance\Repair\PowerShell\Automation\winstorm-repair-launcher\scripts\run-winstorm.ps1"
```

## Verification

```powershell
C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -File "F:\study\Windows\System\Administration\Maintenance\Repair\PowerShell\Automation\winstorm-repair-launcher\tests\Test-WinStormLauncher.ps1"
```

The verification script checks PowerShell 5 parsing for the root launcher and runner, then executes the root launcher once.

## Notes

- This project copies the runner from the Codex workspace. The original was not moved because the clipboard command from the live session depended on that path.
- The rejected Tweaking.com/DISM++ artifacts are intentionally not included.
- Win STORM is a GUI tool; the launcher verifies successful startup, not unattended repair execution.
