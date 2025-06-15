function Validate-IpSubnet {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseApprovedVerbs', '', Scope = 'Function')]
    [CmdletBinding()]
    param(
        [string] $Ip,
        [string] $Network,
        [object] $NetworkConfig
    )

    Test-SubnetMember -SubjectIPAddress $Ip -ObjectIPAddress $($NetworkConfig."$Network".netmask)
}