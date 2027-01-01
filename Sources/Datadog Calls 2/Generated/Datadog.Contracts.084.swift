public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct Channel: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public var channel: Datadog.Path.V2.Integration.MsTeams.Configuration.Channel { .init(contract: contract) }
}
