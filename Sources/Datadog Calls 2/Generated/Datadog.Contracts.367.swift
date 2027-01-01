public import Datadog_Calls_1

extension Datadog.Path.V2.ProductAnalytics {
    public struct Retention: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var retention: Datadog.Path.V2.ProductAnalytics.Retention { .init(contract: contract) }
}
