function New-DevNetworkLinkConfig {
    [CmdletBinding()]
    param(
        [ValidateNotNullOrWhiteSpace()] [string] $NetMask,
        [string[]] $Labels
    )

    @{
        "netmask" = "$NetMask"
        "labels"  = $Labels
    }
}