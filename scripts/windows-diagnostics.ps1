# Read-only Windows diagnostics for IT support tickets.
Write-Output "=== System ==="
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, LastBootUpTime | Format-List
Write-Output "=== CPU / RAM ==="
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores | Format-List
Get-CimInstance Win32_ComputerSystem | Select-Object @{n='RAM_GB';e={[math]::Round($_.TotalPhysicalMemory/1GB,1)}} | Format-List
Write-Output "=== Disk ==="
Get-PSDrive -PSProvider FileSystem | Select-Object Name, @{n='Used_GB';e={[math]::Round($_.Used/1GB,1)}}, @{n='Free_GB';e={[math]::Round($_.Free/1GB,1)}} | Format-Table
Write-Output "=== Network ==="
Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.IPAddress -notlike '169.*'} | Select-Object InterfaceAlias, IPAddress | Format-Table
Write-Output "=== Top processes (CPU) ==="
Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Name, CPU | Format-Table
