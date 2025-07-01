function New-DevNetworkBuilder {
    [CmdletBinding()]
    param(
        [hashtable] $NetworkHostsConfig,
        [object] $NetworkLinksConfig
    )

    $producedNetworkHostsConfig = @{}

    foreach ($networkHostConfig in $NetworkHostsConfig.GetEnumerator()) {
        $actualNetworkHostName = $networkHostConfig.Key
        $actualNetworkHostConfig = $networkHostConfig.Value

        $DevNetworkHostConfig = @{
            SshPrivateKey = if ($null -ne $actualNetworkHostConfig.ssh) { $actualNetworkHostConfig.ssh."private-key" }
            SshPublicKey  = if ($null -ne $actualNetworkHostConfig.ssh) { $actualNetworkHostConfig.ssh."public-key" }
            Labels        = $actualNetworkHostConfig.labels
            Interfaces    = {
                $ifaces = @{}

                foreach ($actualNetworkHostConfigInterface in $actualNetworkHostConfig.interfaces.GetEnumerator()) {
                    $nicName = $actualNetworkHostConfigInterface.Key
                    $nicConfig = @{
                        Ip                 = "$($NetworkHostsConfig."$actualNetworkHostName".interfaces."$nicName".ip)"
                        Mac                = "$($NetworkHostsConfig."$actualNetworkHostName".interfaces."$nicName".mac)"
                        LinkKind           = "$($NetworkHostsConfig."$actualNetworkHostName".interfaces."$nicName".link_kind)"
                        NetworkLinksConfig = $networkLinksConfig
                    }

                    $ifaces."$nicName" = New-DevNetworkHostInterface @nicConfig
                }

                $ifaces
            }.GetNewClosure()
            Features      = { $actualNetworkHostConfig.features }.GetNewClosure()
        }

        $producedNetworkHostsConfig."$actualNetworkHostName" = New-DevNetworkHost @DevNetworkHostConfig
    }

    $producedNetworkHostsConfig
}
