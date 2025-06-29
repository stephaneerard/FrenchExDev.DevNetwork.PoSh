function New-DevNetworkHost {
    [CmdletBinding()]
    param(
        [string] $SshPrivateKey,
        [string] $SshPublicKey,
        [string[]] $Labels,
        [scriptblock] $Interfaces,
        [scriptblock] $Features
    )

    $hostObject = @{}

    if (![string]::IsNullOrEmpty($SshPrivateKey)) {
        $hostObject.SshPrivateKey = $SshPrivateKey
    }

    if (![string]::IsNullOrEmpty($SshPublicKey)) {
        $hostObject.SshPublicKey = $SshPublicKey
    }

    if ($null -ne $Interfaces) {
        $hostObject.interfaces = Invoke-Command $Interfaces
    }

    if ($null -ne $Features) {
        $hostObject.features = Invoke-Command $Features
    }

    if($null -ne $Labels) {
        $hostObject.labels = $Labels
    }

    $hostObject
}

function New-DevNetworkMap {
    [CmdletBinding()]
    param(
        [object] $simplifiedNetworkHostsConfig
    )

}