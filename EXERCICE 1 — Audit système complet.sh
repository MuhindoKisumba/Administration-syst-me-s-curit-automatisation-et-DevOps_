# Audit système complet
$report = [PSCustomObject]@{
    Hostname = hostname
    OS = (Get-Content /etc/os-release | Select-String PRETTY_NAME).ToString().Split("=")[1]
    Kernel = uname -r
    CPU = (lscpu | Select-String "Model name").ToString().Split(":")[1].Trim()
    RAM = (free -h | Select-String Mem).ToString()
    Disk = (df -h / | Select-Object -Skip 1)
    Uptime = uptime
}

$report | Export-Csv "audit_systeme.csv" -NoTypeInformation
