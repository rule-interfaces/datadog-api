public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset {
    public struct Parts: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset {
    public var parts: Datadog.Path.V2.Gpu.Benchmarks.Dataset.Parts { .init(contract: contract, datasetId: datasetId) }
}
