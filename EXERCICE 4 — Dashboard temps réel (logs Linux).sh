while ($true) {
    Clear-Host

    $cpu = top -bn1 | Select-String "Cpu"
    $ram = free -h | Select-String Mem
    $users = who

    Write-Host "===== MONITORING ====="
    Write-Host $cpu
    Write-Host $ram
    Write-Host "Utilisateurs connectés:"
    Write-Host $users

    Start-Sleep -Seconds 5
}
