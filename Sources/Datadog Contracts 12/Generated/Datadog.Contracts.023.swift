public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scan: Scan.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Request.Create) async throws(Datadog.Failure) -> Datadog.McpScanRequestResponse
            func get(jobId: String) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis-sca/dependencies/scan"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Request.Create.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis-sca/dependencies/scan"
        \.jobId
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan {
    public enum Request {}
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.McpScanRequestData

        public init(data: Datadog.McpScanRequestData) {
            self.data = data
        }
    }
}
