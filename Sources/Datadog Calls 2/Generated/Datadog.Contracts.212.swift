public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct MsTeams: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var msTeams: Datadog.Path.V2.Integration.MsTeams { .init(contract: contract) }
}
