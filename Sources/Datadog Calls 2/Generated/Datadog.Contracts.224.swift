public import Datadog_Calls_1

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config.RestrictionQueries {
    public var user: Datadog.Path.V2.Logs.Config.RestrictionQueries.User { .init(contract: contract) }
}
