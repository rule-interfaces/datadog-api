public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.GoogleChat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var app: DatadogContracts12.V2.Integration.GoogleChat.Organizations.App { get }
            var delegatedUser: DatadogContracts12.V2.Integration.GoogleChat.Organizations.DelegatedUser { get }
            var organizationHandles: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles { get }
            var targetAudiences: DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences { get }
            func list() async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationsResponse
            func get(organizationBindingId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationResponse
            func delete(organizationBindingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
    }
}
