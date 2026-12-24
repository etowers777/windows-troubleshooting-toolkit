
<#
.SYNOPSIS
    Collects basic Windows system health information.

.DESCRIPTION
    Retrieves hardware information, operating system details,
    available system memory, last boot time, and system uptime.

.NOTES
    Author: Emmanuel Torres
    Version: 1.0
    Project: Windows Troubleshooting Toolkit
#>

# Retrieve system information
$computer = Get-CimInstance -ClassName Win32_ComputerSystem

# Retrieve operating system information
$os = Get-CimInstance -ClassName Win32_OperatingSystem

# Calculate system uptime
$uptime = (Get-Date) - $os.LastBootUpTime

# Display system information
Write-Host "===== SYSTEM HEALTH REPORT =====" -ForegroundColor Cyan

[PSCustomObject]@{
    ComputerName = $computer.Name
    Manufacturer = $computer.Manufacturer
    Model        = $computer.Model
    OS           = $os.Caption
    OSVersion    = $os.Version
    Architecture = $os.OSArchitecture
    TotalRAM_GiB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
    LastBootTime = $os.LastBootUpTime
    Uptime       = "$($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m"
} | Format-List
