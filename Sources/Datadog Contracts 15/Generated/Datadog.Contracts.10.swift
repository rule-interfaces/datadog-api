public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts15.V2.ModelLabApi.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Star: Star.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(projectId: Int64) async throws(Datadog.Failure)
            func delete(projectId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects.Star: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Projects.Star.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/model-lab-api/projects"
        \.projectId
        "star"
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects.Star.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/model-lab-api/projects"
        \.projectId
        "star"
    }
}
