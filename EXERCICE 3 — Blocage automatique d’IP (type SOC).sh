# Détection brute force + blocage
$ips = Get-Content /var/log/auth.log |
    Select-String "Failed password" |
    ForEach-Object {
        ($_ -split "from ")[1].Split(" ")[0]
    }

$badIPs = $ips | Group-Object | Where-Object { $_.Count -gt 5 }

foreach ($ip in $badIPs) {
    Write-Host "Blocage IP: $($ip.Name)"
    sudo iptables -A INPUT -s $ip.Name -j DROP
}
