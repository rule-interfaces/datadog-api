public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts21.V2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relationships: Relationships.Interface, Sendable {
        public protocol Interface {
            var identityProviders: DatadogContracts21.V2.Users.Relationships.IdentityProviders { get }
        }
    }
}

extension DatadogContracts21.V2.Users.Relationships: HTTP.Interface {}
