public import Datadog_Calls_1

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public struct Role: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public var role: Datadog.Path.V2.Logs.Config.RestrictionQueries.Role { .init(contract: contract) }
}
