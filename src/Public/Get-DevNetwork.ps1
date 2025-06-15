function Get-DevNetwork {
    [CmdletBinding()]
    param(
        [string] $Configuration = "home",
        [string] $ScriptName = "./00-myDevNetwork" 
    )

    . "${ScriptName}.ps1"
}
