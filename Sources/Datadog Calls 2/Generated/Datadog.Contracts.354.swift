public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct ProductAnalytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var productAnalytics: Datadog.Path.V2.ProductAnalytics { .init(contract: contract) }
}
