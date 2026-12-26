Write-Host "================================="
Write-Host "       WINDOWS GAMING TOOLS"
Write-Host "================================="

Write-Host "`n[WINDOWS]"
Get-CimInstance Win32_OperatingSystem |
    Select-Object Caption, Version

Write-Host "`n[CPU]"
Get-CimInstance Win32_Processor |
    Select-Object -First 1 -ExpandProperty Name

Write-Host "`n[GPU]"
Get-CimInstance Win32_VideoController |
    Select-Object Name

Write-Host "`n[RAM]"
$ram = Get-CimInstance Win32_ComputerSystem
"Installed RAM: {0:N1} GB" -f ($ram.TotalPhysicalMemory / 1GB)

Write-Host "`n[STORAGE]"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 1)}}

Write-Host "`nSystem report complete!"
