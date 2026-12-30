public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectFacetKeys: ProjectFacetKeys.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ModelLabFacetKeysResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/project-facet-keys"
    }
}
