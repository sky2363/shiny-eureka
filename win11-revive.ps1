<#
.SYNOPSIS
    Aggressive Windows 11 optimization for legacy hardware.
.DESCRIPTION
    Disables high-disk-usage services, telemetry, and background bloat to optimize
    performance on older mechanical HDDs and limited RAM setups.
#>

Write-Host "Initializing Shiny-Eureka Legacy Hardware Optimization..." -ForegroundColor Cyan

# 1. Disable Services that kill mechanical HDDs
Write-Host "Disabling SysMain (SuperFetch) and Search Indexing..."
Stop-Service -Name "SysMain" -WarningAction SilentlyContinue
Set-Service -Name "SysMain" -StartupType Disabled
Stop-Service -Name "WSearch" -WarningAction SilentlyContinue
Set-Service -Name "WSearch" -StartupType Disabled

# 2. Disable Windows Telemetry & Data Collection
Write-Host "Stripping Telemetry and Diagnostics..."
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0
Stop-Service -Name "DiagTrack" -WarningAction SilentlyContinue
Set-Service -Name "DiagTrack" -StartupType Disabled

# 3. Optimize Visual Effects for Older GPUs/RAM
Write-Host "Adjusting Visual Effects for Performance..."
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 2

Write-Host "Optimization Complete. A system reboot is highly recommended." -ForegroundColor Green
