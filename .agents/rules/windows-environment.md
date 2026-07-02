---
trigger: always_on
---

> **Environment Context:** You are operating in a Windows environment where the default terminal is PowerShell.
> **Terminal Execution Rules:**
> * **DO NOT** use Unix/Linux commands such as `ls`, `grep`, `cat`, `rm`, or `pwd`.
> * **USE** Windows/PowerShell native equivalents strictly: use `Get-ChildItem` (or `dir`), `Select-String`, `Get-Content`, `Remove-Item`, and `Get-Location`.
> * **Process Execution:** When running batch scripts or external processes, ensure they do not hang the terminal waiting for interactive input. Use non-interactive flags (e.g., `--yes`, `--force`) or wrap them appropriately (e.g., `cmd /c`).