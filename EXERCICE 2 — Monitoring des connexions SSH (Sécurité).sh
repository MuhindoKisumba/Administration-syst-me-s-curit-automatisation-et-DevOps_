# Analyse logs SSH
$logs = Get-Content /var/log/auth.log -Tail 200

$failed = $logs | Select-String "Failed password"
$success = $logs | Select-String "Accepted password"

[PSCustomObject]@{
    FailedAttempts = $failed.Count
    SuccessLogins = $success.Count
} | Format-Table
