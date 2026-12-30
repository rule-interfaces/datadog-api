public import Datadog_Calls_1

extension Datadog.Path.V2.Rum {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var analytics: Datadog.Path.V2.Rum.Analytics { .init(contract: contract) }
}
