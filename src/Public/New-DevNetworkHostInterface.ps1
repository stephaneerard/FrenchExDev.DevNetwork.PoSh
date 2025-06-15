function New-DevNetworkHostInterface {
    [CmdletBinding()]
    param(
        [ValidateNotNullOrWhiteSpace()] [string] $Ip,
        [ValidateNotNullOrWhiteSpace()] [string] $Mac,
        [string] $LinkKind,
        [object] $NetworkLinksConfig
    )

    $interfaceObject = @{
        "ip"  = "$Ip"
        "mac" = "$Mac"
    }

    if (![string]::IsNullOrEmpty($LinkKind)) {
        $interfaceObject.link_kind = $LinkKind
        $netmask = $($NetworkLinksConfig."$LinkKind".netmask)
        if ($(Test-SubnetMember -SubjectIPAddress $Ip -ObjectIPAddress $netmask) -eq $false) {
            throw "invalid network config ip:'$ip' mask:'$netmask' link-kind:'$LinkKind'"
        }
    }

    $interfaceObject
}
