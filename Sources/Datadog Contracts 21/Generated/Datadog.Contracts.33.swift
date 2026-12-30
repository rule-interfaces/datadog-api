public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts21.V2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Datadog.Failure) -> Datadog.UserTeamsResponse
        }
    }
}

extension DatadogContracts21.V2.Users.Memberships: HTTP.Interface {}

extension DatadogContracts21.V2.Users.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.userId
        "memberships"
    }
}
