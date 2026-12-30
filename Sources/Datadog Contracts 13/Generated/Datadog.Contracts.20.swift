public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                queueId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.LLMObsDeleteAnnotationsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "annotations/delete"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDeleteAnnotationsDataRequest

        public init(data: Datadog.LLMObsDeleteAnnotationsDataRequest) {
            self.data = data
        }
    }
}
