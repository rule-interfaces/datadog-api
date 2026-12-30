public import Datadog_Calls_1

extension Datadog.Path.V2.ProductAnalytics {
    public struct Journey: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var journey: Datadog.Path.V2.ProductAnalytics.Journey { .init(contract: contract) }
}
