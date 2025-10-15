# Self-Healing PC Assistant 

A PowerShell-based automation tool that detects and fixes common PC issues, helping users keep their Windows systems running smoothly without manual intervention.

---

## Features 
- Automatically detects common Windows issues:
  - Missing or pending updates
  - Stopped or malfunctioning services
  - Temporary file clutter
  - System performance bottlenecks
- Applies automated fixes to improve system stability
- Runs directly from PowerShell for easy deployment

---

## Tech Stack 
- **VS Code** – development environment
- **PowerShell** – scripting and automation
- Windows OS

---

## Prerequisites 
- Windows OS
- PowerShell (run as Administrator)
- [Chocolatey](https://chocolatey.org/) package manager

> 💡 Note: The script requires Chocolatey for installing/updating certain packages.  
> When I first ran the script, I encountered an error due to Chocolatey not being installed. Installing Choco fixed the issue, and the script ran successfully.

---

## Installation & Setup 💻
1. **Clone the repository**
```powershell
git clone https://github.com/YourUsername/self-healing-pc-assistant.git
