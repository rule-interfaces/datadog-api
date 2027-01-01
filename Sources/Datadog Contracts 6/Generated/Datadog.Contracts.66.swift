public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var cloudflare: DatadogContracts6.V2.Integrations.Cloudflare { get }
            var confluentCloud: DatadogContracts6.V2.Integrations.ConfluentCloud { get }
            var fastly: DatadogContracts6.V2.Integrations.Fastly { get }
            var okta: DatadogContracts6.V2.Integrations.Okta { get }
            func list() async throws(Datadog.Failure) -> Datadog.ListIntegrationsResponse
        }
    }
}

extension DatadogContracts6.V2.Integrations: HTTP.Interface {}

extension DatadogContracts6.V2.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations"
    }
}
