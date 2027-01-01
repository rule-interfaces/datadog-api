public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func replace(contentPackId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Deactivate: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.ContentPacks.Deactivate.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/content_packs"
        \.contentPackId
        "deactivate"
    }
}
