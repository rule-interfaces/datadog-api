public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts21.V2.UserAuthorizedClients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Client: Client.Interface, Sendable {
        public protocol Interface {
            func delete(clientId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.UserAuthorizedClients.Client: HTTP.Interface {}

extension DatadogContracts21.V2.UserAuthorizedClients.Client.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/user_authorized_clients/client"
        \.clientId
    }
}
