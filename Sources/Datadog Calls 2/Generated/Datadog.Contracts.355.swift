public import Datadog_Calls_1

extension Datadog.Path.V2.ProductAnalytics {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics {
    public var accounts: Datadog.Path.V2.ProductAnalytics.Accounts { .init(contract: contract) }
}
