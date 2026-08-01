ps aux | ForEach-Object {
    if ($_ -match "nc|netcat|nmap") {
        Write-Host "Process suspect détecté: $_"
    }
}
