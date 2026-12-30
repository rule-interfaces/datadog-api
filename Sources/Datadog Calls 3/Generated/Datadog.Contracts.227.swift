public import Datadog_Calls_1

extension Datadog.Path.V2.ProductAnalytics {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var analytics: Datadog.Path.V2.ProductAnalytics.Analytics { .init(contract: contract) }
}
