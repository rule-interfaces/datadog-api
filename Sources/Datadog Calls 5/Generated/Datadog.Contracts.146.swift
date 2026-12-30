public import Datadog_Calls_1

extension Datadog.Path.V2.Usage {
    public struct Quotas: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var quotas: Datadog.Path.V2.Usage.Quotas { .init(contract: contract) }
}
