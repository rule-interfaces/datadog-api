public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts13.V2.LlmObs.V1.Projects.Delete.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Delete: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Delete.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/projects/delete"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Projects.Delete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Delete {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.Projects.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDeleteProjectsDataRequest

        public init(data: Datadog.LLMObsDeleteProjectsDataRequest) {
            self.data = data
        }
    }
}
