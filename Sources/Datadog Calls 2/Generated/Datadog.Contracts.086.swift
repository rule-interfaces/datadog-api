public import Datadog_Calls_1

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct UserBinding: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public var userBinding: Datadog.Path.V2.Integration.MsTeams.Configuration.UserBinding { .init(contract: contract) }
}
