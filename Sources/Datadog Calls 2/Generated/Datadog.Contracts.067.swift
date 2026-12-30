public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Gpu: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var gpu: Datadog.Path.V2.Gpu { .init(contract: contract) }
}
