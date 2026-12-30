public import Datadog_Calls_1

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Runs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public var runs: Datadog.Path.V2.Gpu.Benchmarks.Runs { .init(contract: contract) }
}
