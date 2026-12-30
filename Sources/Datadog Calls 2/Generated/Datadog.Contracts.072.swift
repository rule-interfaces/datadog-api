public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct TestConnection: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public var testConnection: Datadog.Path.V2.Gpu.Benchmarks.TestConnection { .init(contract: contract) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.TestConnection {
    public func callAsFunction(data: Datadog.GpuBenchmarkConnectionTestCreateData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkConnectionTestResponse {
        try await self.contract.v2.gpu.benchmarks.testConnection(DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.RequestValues.CallAsFunction(data: data))
    }
}
