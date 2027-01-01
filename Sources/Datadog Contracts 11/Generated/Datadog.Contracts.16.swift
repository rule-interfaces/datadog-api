public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SecurityFilterVersionsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/security_filters/versions"
    }
}
