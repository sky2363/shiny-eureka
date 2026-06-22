# Shiny-Eureka: Legacy Hardware Reviver

A collection of aggressive optimization scripts designed to make Windows 11 highly responsive on severely aging hardware. 

Modern operating systems heavily assume the presence of NVMe SSDs and high-speed memory. When installed on older architectures—particularly two-decade-old laptops running on mechanical drives (e.g., standard 300GB HDDs) and unconventional memory pools (like 10GB RAM setups)—Windows 11 suffers from extreme disk thrashing and background process bloat. 

Shiny-Eureka automates the exact registry edits and service modifications needed to revive these machines, keeping them functional and out of e-waste landfills.

## Features
* **Mechanical Drive Rescue:** Permanently disables SysMain (SuperFetch) and Windows Search Indexing, which are notorious for causing 100% disk usage on spinning HDDs.
* **Telemetry Stripping:** Removes background diagnostics that consume limited CPU cycles on older processors.
* **Memory Optimization:** Adjusts visual effects and background app permissions to ensure smooth operation on limited or mismatched RAM configurations.

## Usage
1. Download the `win11-revive.ps1` script.
2. Open PowerShell as Administrator.
3. Run the script: `.\win11-revive.ps1`
4. Reboot the system.

*Disclaimer: These scripts aggressively modify Windows services. Review the code before executing.*
