# Analyse connexions réseau
$connections = netstat -tunap 2>$null

$connections | Select-String "ESTABLISHED" |
    ForEach-Object {
        ($_ -split "\s+")[-2]
    } | Group-Object | Sort-Object Count -Descending | Select-Object -First 10
