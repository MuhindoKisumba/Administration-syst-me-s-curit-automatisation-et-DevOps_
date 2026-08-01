$backupPath = "/backup/db_$(Get-Date -Format yyyyMMdd).sql"

pg_dump -U postgres mydb > $backupPath

if (Test-Path $backupPath) {
    Write-Host "Backup OK"
} else {
    Write-Host "Erreur backup"
}
