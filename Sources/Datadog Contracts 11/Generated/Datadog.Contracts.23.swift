public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct States: States.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringContentPackStatesResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks.States: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks.States.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/content_packs/states"
    }
}
