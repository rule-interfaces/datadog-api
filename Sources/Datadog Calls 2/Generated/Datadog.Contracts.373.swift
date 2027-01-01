public import Datadog_Calls_1

extension Datadog.Path.V2.ProductAnalytics {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var users: Datadog.Path.V2.ProductAnalytics.Users { .init(contract: contract) }
}
