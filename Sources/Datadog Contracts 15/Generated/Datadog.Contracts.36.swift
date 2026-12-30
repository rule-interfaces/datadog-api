public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var openidConfiguration: DatadogContracts15.V2.Oauth2.WellKnown.OpenidConfiguration { get }
            var sites: DatadogContracts15.V2.Oauth2.WellKnown.Sites { get }
        }
    }
}

extension DatadogContracts15.V2.Oauth2.WellKnown: HTTP.Interface {}
