public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset {
    public struct Part: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let part: Int64
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset {
    public func part(_ part: Int64) -> Datadog.Path.V2.Gpu.Benchmarks.Dataset.Part { .init(contract: contract, datasetId: datasetId, part: part) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset.Part {
    public func replace(file: HTTP.Body.Multipart.File) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetPartResponse {
        try await self.contract.v2.gpu.benchmarks.datasets.parts.replace(datasetId: self.datasetId, part: self.part, DatadogContracts4.V2.Gpu.Benchmarks.Datasets.Parts.Request.Replace(file: file))
    }
}
