function Get-DevNetwork {
    [CmdletBinding()]
    param(
        [string] $Configuration = "home",
        [string] $ScriptName = "./00-myDevNetwork",
        [string] $ScriptArgs,
        [string] $WorkingDirectory
    )

    if (![string]::IsNullOrEmpty($WorkingDirectory)) {
        Push-Location $WorkingDirectory
    }

    $exp = ". $ScriptName.ps1 $ScriptArgs"

    Invoke-Expression $exp
    
    if (![string]::IsNullOrEmpty($WorkingDirectory)) {
        Pop-Location
    }
}
