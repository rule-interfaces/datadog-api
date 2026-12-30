public import Datadog_Calls_1

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Sweeps: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public var sweeps: Datadog.Path.V2.Gpu.Benchmarks.Sweeps { .init(contract: contract) }
}
