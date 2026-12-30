public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct NodeTypes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public var nodeTypes: Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes { .init(contract: contract) }
}
