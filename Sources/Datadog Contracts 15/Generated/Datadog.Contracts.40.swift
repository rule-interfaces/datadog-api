public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var wellKnown: DatadogContracts15.V2.Oauth2.WellKnown { get }
            var clients: DatadogContracts15.V2.Oauth2.Clients { get }
            var register: DatadogContracts15.V2.Oauth2.Register { get }
        }
    }
}

extension DatadogContracts15.V2.Oauth2: HTTP.Interface {}
