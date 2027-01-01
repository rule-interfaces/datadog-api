public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct TreeSitterWasm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public var treeSitterWasm: Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm { .init(contract: contract) }
}
