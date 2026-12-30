public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NamedSpaces: NamedSpaces.Interface, Sendable {
        public protocol Interface {
            func get(domainName: String, spaceDisplayName: String) async throws(Datadog.Failure) -> Datadog.GoogleChatAppNamedSpaceResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.App.NamedSpaces: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.App.NamedSpaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations/app/named-spaces"
        \.domainName
        \.spaceDisplayName
    }
}
