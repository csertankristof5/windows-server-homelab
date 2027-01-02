param(
    [Parameter(Mandatory = $true)][string]$Benutzer
)

Import-Module ActiveDirectory

$Konto = Get-ADUser -Identity $Benutzer -ErrorAction SilentlyContinue
if (-not $Konto) {
    Write-Host "Benutzer '$Benutzer' wurde nicht gefunden." -ForegroundColor Red
    return
}

$NeuesPasswort = Read-Host "Neues Kennwort fuer $($Konto.Name)" -AsSecureString
Set-ADAccountPassword -Identity $Benutzer -NewPassword $NeuesPasswort -Reset
Set-ADUser -Identity $Benutzer -PasswordNeverExpires $false
Set-ADUser -Identity $Benutzer -ChangePasswordAtLogon $true
Unlock-ADAccount -Identity $Benutzer

Write-Host "Kennwort fuer $($Konto.Name) ($Benutzer) wurde zurueckgesetzt." -ForegroundColor Green
Write-Host "Der Benutzer muss das Kennwort bei der naechsten Anmeldung aendern." -ForegroundColor Green
