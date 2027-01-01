public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependencies: Dependencies.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetDependenciesResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/datasets/dependencies"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetDependenciesRequestData

        public init(data: Datadog.SecurityMonitoringDatasetDependenciesRequestData) {
            self.data = data
        }
    }
}
