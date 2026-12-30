public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts16.V2.OrgAuthorizedClients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func delete(orgAuthorizedClientId: String, userId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.User: HTTP.Interface {}

extension DatadogContracts16.V2.OrgAuthorizedClients.User.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
        "user"
        \.userId
    }
}
