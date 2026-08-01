Get-ChildItem /var/log -Recurse |
    Sort-Object Length -Descending |
    Select-Object FullName, Length -First 10
