public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Csm.Settings.AgentlessHosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Facets: Facets.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CsmAgentlessHostFacetsResponse
        }
    }
}

extension DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Facets: HTTP.Interface {}

extension DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Facets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/settings/agentless_hosts/facets"
    }
}
