public import Datadog_Types
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.ModelLabApi.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            func list(projectId: Int64) async throws(Datadog.Failure) -> Datadog.ModelLabProjectArtifactsResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects.Artifacts: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Projects.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/projects"
        \.projectId
        "artifacts"
    }
}
