<#
.SYNOPSIS
    Aggressive Windows 11 optimization for legacy hardware.
.DESCRIPTION
    Creates a system restore point, disables high-disk-usage services, strips telemetry, 
    removes pre-installed bloatware, and bypasses TPM/CPU upgrade checks for older systems.
#>

Write-Host "Initializing Shiny-Eureka Legacy Hardware Optimization..." -ForegroundColor Cyan

# 1. Create a System Restore Point (Safety First)
Write-Host "Creating System Restore Point..." -ForegroundColor Yellow
Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
Checkpoint-Computer -Description "Pre-Shiny-Eureka Optimization" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue

# 2. Disable Services that kill mechanical HDDs
Write-Host "Disabling SysMain (SuperFetch) and Search Indexing..."
Stop-Service -Name "SysMain" -WarningAction SilentlyContinue
Set-Service -Name "SysMain" -StartupType Disabled
Stop-Service -Name "WSearch" -WarningAction SilentlyContinue
Set-Service -Name "WSearch" -StartupType Disabled

# 3. Disable Windows Telemetry & Data Collection
Write-Host "Stripping Telemetry and Diagnostics..."
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0
Stop-Service -Name "DiagTrack" -WarningAction SilentlyContinue
Set-Service -Name "DiagTrack" -StartupType Disabled

# 4. Remove UWP Bloatware (Frees up memory and disk space)
Write-Host "Removing unnecessary pre-installed background apps..."
$bloatware = @("Microsoft.BingNews", "Microsoft.GetHelp", "Microsoft.Getstarted", "Microsoft.WindowsFeedbackHub", "Microsoft.XboxApp", "Microsoft.YourPhone")
foreach ($app in $bloatware) {
    Get-AppxPackage -Name $app -AllUsers | Remove-AppxPackage -ErrorAction SilentlyContinue
}

# 5. Bypass Windows 11 Hardware Checks (TPM 2.0 / CPU) for future updates
Write-Host "Bypassing strict Windows 11 Hardware Checks for Legacy CPUs..."
$registryPath = "HKLM:\SYSTEM\Setup\MoSetup"
If (!(Test-Path $registryPath)) { New-Item -Path $registryPath -Force | Out-Null }
Set-ItemProperty -Path $registryPath -Name "AllowUpgradesWithUnsupportedTPMOrCPU" -Value 1 -Type DWord

# 6. Optimize Visual Effects for Older GPUs/RAM
Write-Host "Adjusting Visual Effects for Performance..."
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 2

Write-Host "Optimization Complete. A system reboot is highly recommended." -ForegroundColor Green
