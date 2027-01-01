public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NodeTypes: NodeTypes.Interface, Sendable {
        public protocol Interface {
            func get(language: String) async throws(Datadog.Failure) -> Datadog.NodeTypesResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/static-analysis-server/node-types"
        \.language
    }
}
