public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var scopesRestriction: DatadogContracts8.V2.Oauth2.Clients.ScopesRestriction { get }
        }
    }
}

extension DatadogContracts8.V2.Oauth2.Clients: HTTP.Interface {}
