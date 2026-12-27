<#
.SYNOPSIS
  Windows shortcuts quick reference (prints only, makes no changes).
.DESCRIPTION
  Companion for: "The Ultimate Guide to Windows Shortcuts"
  https://techstack-it.blogspot.com/2026/04/ultimate-guide-to-windows-shortcuts.html
  Safety: report-only. Full list: ../Windows/Windows-Shortcuts-and-Commands.md
#>
[CmdletBinding()]
param()
@(
  'Win+E  File Explorer'
  'Win+R  Run dialog'
  'Win+X  Power user menu'
  'Win+L  Lock PC'
  'Win+Shift+S  Screenshot'
  'Ctrl+Shift+Esc  Task Manager'
  'Win+Tab  Task view'
  'Win+D  Show desktop'
) | ForEach-Object { Write-Output $_ }
