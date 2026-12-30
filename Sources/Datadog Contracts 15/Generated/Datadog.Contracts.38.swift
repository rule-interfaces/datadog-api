public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var scopesRestriction: DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction { get }
        }
    }
}

extension DatadogContracts15.V2.Oauth2.Clients: HTTP.Interface {}
