public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum.Config {
    public struct RetentionQuota: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config {
    public var retentionQuota: Datadog.Path.V2.Rum.Config.RetentionQuota { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config {
    public struct TeamsOwnership: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config {
    public var teamsOwnership: Datadog.Path.V2.Rum.Config.TeamsOwnership { .init(contract: contract) }
}
