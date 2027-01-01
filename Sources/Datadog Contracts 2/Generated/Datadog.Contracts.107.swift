public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Csm.Settings.Hosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Facets: Facets.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CsmUnifiedHostFacetsResponse
        }
    }
}

extension DatadogContracts2.V2.Csm.Settings.Hosts.Facets: HTTP.Interface {}

extension DatadogContracts2.V2.Csm.Settings.Hosts.Facets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/settings/hosts/facets"
    }
}
