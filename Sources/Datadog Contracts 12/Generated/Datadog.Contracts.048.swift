import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetAst: GetAst.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.GetAstResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/static-analysis-server/get-ast"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetAstRequestData
        @Named("_authentication_token")
        public var authenticationToken: String?

        public init(data: Datadog.GetAstRequestData, authenticationToken: String? = nil) {
            self.data = data
            self.authenticationToken = authenticationToken
        }
    }
}
