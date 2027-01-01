public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Datadog.Failure) -> Datadog.UserResponse
        }
    }
}

extension DatadogContracts13.V2.Users.Orgs: HTTP.Interface {}

extension DatadogContracts13.V2.Users.Orgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.userId
        "orgs"
    }
}
