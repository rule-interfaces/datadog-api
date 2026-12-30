public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.Oauth2.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sites: Sites.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.OAuth2WellKnownSitesResponse
        }
    }
}

extension DatadogContracts15.V2.Oauth2.WellKnown.Sites: HTTP.Interface {}

extension DatadogContracts15.V2.Oauth2.WellKnown.Sites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/oauth2/.well-known/sites"
    }
}
