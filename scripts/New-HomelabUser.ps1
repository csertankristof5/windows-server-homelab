<#
.SYNOPSIS
    Erstellt einen neuen AD-Benutzer und fuegt ihn einer Abteilungsguppe hinzu.
.DESCRIPTION
    Onboarding-Skript fuer das Homelab (homelab.local):
    - Benutzer in der OU "FIRMA\Benutzer" anlegen
    - Startkennwort setzen, Aenderung bei erster Anmeldung erzwingen
    - Benutzer in die angegebene Sicherheitsgruppe aufnehmen
.EXAMPLE
    .\New-HomelabUser.ps1 -Vorname Peter -Nachname Probe -Gruppe GG_Vertrieb
#>
param(
    [Parameter(Mandatory = $true)][string]$Vorname,
    [Parameter(Mandatory = $true)][string]$Nachname,
    [Parameter(Mandatory = $true)][string]$Gruppe
)

Import-Module ActiveDirectory

$Benutzername = ($Vorname.Substring(0,1) + $Nachname).ToLower()
$OU = "OU=Benutzer,OU=FIRMA,DC=homelab,DC=local"

if (Get-ADUser -Filter "SamAccountName -eq '$Benutzername'" -ErrorAction SilentlyContinue) {
    Write-Host "Benutzer $Benutzername existiert bereits." -ForegroundColor Yellow
    return
}

$Kennwort = Read-Host "Startkennwort fuer $Benutzername" -AsSecureString

New-ADUser `
    -Name "$Vorname $Nachname" `
    -GivenName $Vorname `
    -Surname $Nachname `
    -SamAccountName $Benutzername `
    -UserPrincipalName "$Benutzername@homelab.local" `
    -Path $OU `
    -AccountPassword $Kennwort `
    -ChangePasswordAtLogon $true `
    -Enabled $true

Add-ADGroupMember -Identity $Gruppe -Members $Benutzername

Write-Host "Benutzer $Benutzername erstellt und zur Gruppe $Gruppe hinzugefuegt." -ForegroundColor Green
Get-ADUser $Benutzername -Properties MemberOf | Select-Object Name, SamAccountName, Enabled
