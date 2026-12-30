public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DelegatedUser: DelegatedUser.Interface, Sendable {
        public protocol Interface {
            func get(organizationBindingId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatDelegatedUserResponse
            func delete(organizationBindingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.DelegatedUser: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.DelegatedUser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "delegated-user"
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.DelegatedUser.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "delegated-user"
    }
}
