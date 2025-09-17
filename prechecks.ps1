<# Pre-Upgrade Checks Script: pre-upgrade-script.ps1 #>
 
Write-Host "Running Pre-Upgrade Checks..."
 
# 1. Check OS version

$os = Get-CimInstance Win32_OperatingSystem

Write-Host "Current OS: $($os.Caption) $($os.Version)"
 
# 2. Check free disk space (min 20GB recommended)

$disk = Get-PSDrive C

if ($disk.Free -lt 20GB) {

    Write-Warning "Not enough disk space on C: Drive. Free up space before upgrade."

} else {

    Write-Host "Disk space OK: $([math]::Round($disk.Free/1GB,2)) GB Free"

}
 
# 3. Check pending reboots

$pending = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending" -ErrorAction SilentlyContinue)

if ($pending) {

    Write-Warning "Pending reboot detected. Please reboot before upgrade."

} else {

    Write-Host "No pending reboot."

}
 
# 4. Backup registry keys (lightweight precaution)

$backupPath = "C:\UpgradeBackup"

New-Item -ItemType Directory -Path $backupPath -Force

reg export HKLM\SYSTEM "$backupPath\SYSTEM.reg"

reg export HKLM\SOFTWARE "$backupPath\SOFTWARE.reg"
 
Write-Host "Pre-Upgrade Checks completed."
