import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analyze: Analyze.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.AnalysisResponse
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/static-analysis-server/analyze"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze {
    public enum RequestValues {}
}

extension DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnalysisRequestData
        @Named("_authentication_token")
        public var authenticationToken: String?

        public init(data: Datadog.AnalysisRequestData, authenticationToken: String? = nil) {
            self.data = data
            self.authenticationToken = authenticationToken
        }
    }
}
