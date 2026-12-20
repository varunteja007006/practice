# Windows workstation

- Use PowerShell syntax and full command names. Use `Join-Path` and quote paths that contain spaces.
- Keep new projects under `$HOME\Documents\workspace` and reusable scripts under `$HOME\Documents\workspace\github\scripts`.
- Check for existing tools before installing packages. Prefer user-scoped installations with WinGet when available.
- If a command requires administrator privileges, explain its effect and give the user the command to run. Highlight destructive operations.
