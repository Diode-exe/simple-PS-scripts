Get-ChildItem -Filter *.gguf | ForEach-Object {
    Write-Host "Importing: $($_.Name)..." -ForegroundColor Cyan
    lms import $_.FullName --hard-link
}