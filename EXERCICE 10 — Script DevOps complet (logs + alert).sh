$errors = Get-Content /var/log/syslog | Select-String "error"

if ($errors.Count -gt 10) {
    Write-Host "ALERTE: Trop d'erreurs"
    # Exemple: envoi Telegram
    Invoke-RestMethod -Uri "https://api.telegram.org/botTOKEN/sendMessage" `
        -Method Post `
        -Body @{chat_id="CHAT_ID"; text="ALERTE SERVEUR"}
}
