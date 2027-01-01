public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get(datasetId: String, version: Int64) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Version: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/datasets"
        \.datasetId
        "version"
        \.version
    }
}
