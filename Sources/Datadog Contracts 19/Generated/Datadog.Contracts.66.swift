public import Byte
public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TreeSitterWasm: TreeSitterWasm.Interface, Sendable {
        public protocol Interface {
            func get(file: String) async throws(Datadog.Failure) -> [Byte]
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/static-analysis-server/tree-sitter-wasm"
        \.file
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Datadog.Failure.refusal)
    }
}
