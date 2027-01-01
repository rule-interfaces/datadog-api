public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.StaticAnalysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StaticAnalysisServer: StaticAnalysisServer.Interface, Sendable {
        public protocol Interface {
            var analyze: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.Analyze { get }
            var getAst: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst { get }
            var nodeTypes: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes { get }
            var treeSitterWasm: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm { get }
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer: HTTP.Interface {}
