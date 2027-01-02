param(
    [int]$Tage = 90
)

Import-Module ActiveDirectory

$Grenze = (Get-Date).AddDays(-$Tage)

$Inaktiv = Get-ADUser -Filter { Enabled -eq $true } -Properties LastLogonDate, WhenCreated |
    Where-Object {
        ($_.LastLogonDate -and $_.LastLogonDate -lt $Grenze) -or
        (-not $_.LastLogonDate -and $_.WhenCreated -lt $Grenze)
    } |
    Select-Object Name, SamAccountName, LastLogonDate, WhenCreated |
    Sort-Object LastLogonDate

if ($Inaktiv) {
    Write-Host "Inaktive Konten (keine Anmeldung seit $Tage Tagen):" -ForegroundColor Yellow
    $Inaktiv | Format-Table -AutoSize
    $Inaktiv | Export-Csv -Path "C:\Scripts\InaktiveKonten.csv" -NoTypeInformation -Encoding UTF8
    Write-Host "Bericht gespeichert: C:\Scripts\InaktiveKonten.csv" -ForegroundColor Green
} else {
    Write-Host "Keine inaktiven Konten gefunden." -ForegroundColor Green
}
