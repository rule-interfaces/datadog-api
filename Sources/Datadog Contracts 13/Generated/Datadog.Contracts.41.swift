public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var identityProviders: DatadogContracts13.V2.Users.Relationships.IdentityProviders { get }
        }
    }
}

extension DatadogContracts13.V2.Users.Relationships: HTTP.Interface {}
