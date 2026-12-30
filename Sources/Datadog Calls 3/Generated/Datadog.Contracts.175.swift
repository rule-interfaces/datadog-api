public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct ObsPipelines: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var obsPipelines: Datadog.Path.V2.ObsPipelines { .init(contract: contract) }
}
