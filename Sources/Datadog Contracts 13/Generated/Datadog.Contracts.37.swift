public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts13.V2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Users.Invitations: HTTP.Interface {}

extension DatadogContracts13.V2.Users.Invitations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.userId
        "invitations"
    }
}
