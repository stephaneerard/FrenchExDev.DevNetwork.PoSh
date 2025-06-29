$NetworkManagersSymbols = @{
    Person   = { param([ValidateNotNullOrWhiteSpace()] [string] $Name) "manager=person:$Name" }
    Software = { param([ValidateNotNullOrWhiteSpace()] [string] $Name) "manager=software:$Name" }
}
