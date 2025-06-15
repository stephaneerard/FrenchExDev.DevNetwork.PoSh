function New-DevNetwork {
    [CmdletBinding()]
    param(
        [scriptblock] $Config,
        [scriptblock] $HostConfig
    )

    $devNetwork = @{
        config = $(Invoke-Command $Config)
        hosts  = $(Invoke-Command $HostConfig)
    }

    $devNetwork | Add-Member ScriptMethod -Name GetHostInterfaceAddress -Value {
        param(
            [string] $HostName,
            [string] $Interface,
            [ValidateSet("ip", "mac")] $Kind
        )

        $this.hosts."$HostName".interfaces."$Interface".$kind
    }

    $devNetwork
}
