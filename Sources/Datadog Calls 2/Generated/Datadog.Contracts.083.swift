public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmark.Runs {
    public struct Import: Sendable {
        package let contract: DatadogContracts.API
        package let benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmark.Runs {
    public var `import`: Datadog.Path.V2.Gpu.Benchmark.Runs.Import { .init(contract: contract, benchmarkId: benchmarkId) }
}

extension Datadog.Path.V2.Gpu.Benchmark.Runs.Import {
    public func callAsFunction(file: HTTP.Body.Multipart.File? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse {
        try await self.contract.v2.gpu.benchmarks.runs.`import`(benchmarkId: self.benchmarkId, DatadogContracts10.V2.Gpu.Benchmarks.Runs.Import.RequestValues.CallAsFunction(file: file))
    }
}
