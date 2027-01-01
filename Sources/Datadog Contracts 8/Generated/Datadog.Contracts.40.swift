public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var wellKnown: DatadogContracts8.V2.Oauth2.WellKnown { get }
            var clients: DatadogContracts8.V2.Oauth2.Clients { get }
            var register: DatadogContracts8.V2.Oauth2.Register { get }
        }
    }
}

extension DatadogContracts8.V2.Oauth2: HTTP.Interface {}
