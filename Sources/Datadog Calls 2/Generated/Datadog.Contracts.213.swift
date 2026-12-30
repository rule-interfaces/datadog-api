public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.MsTeams {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.MsTeams {
    public var configuration: Datadog.Path.V2.Integration.MsTeams.Configuration { .init(contract: contract) }
}
