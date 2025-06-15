function Get-DevNetworkHostInterfaceAddress {
    [CmdletBinding()]
    param(
        [parameter(mandatory = $true, ValueFromPipeline = $true)][object] $Network,
        [ValidateNotNullOrWhiteSpace()][string] $HostName,
        [ValidateNotNullOrWhiteSpace()][string] $Interface,
        [ValidateSet("ip", "mac")][string] $Kind
    )

    $Network.GetHostInterfaceAddress($HostName, $Interface, "$Kind")
}