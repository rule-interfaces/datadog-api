public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysisSca {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependencies: Dependencies.Interface, Sendable {
        public protocol Interface {
            var scan: DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan { get }
            func create(_ request: DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis-sca/dependencies"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Request.Create.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies {
    public enum Request {}
}

extension DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScaRequestData?

        public init(data: Datadog.ScaRequestData? = nil) {
            self.data = data
        }
    }
}
