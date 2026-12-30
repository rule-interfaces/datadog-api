public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete { get }
            func callAsFunction(
                queueId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "annotations"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationsDataRequest

        public init(data: Datadog.LLMObsAnnotationsDataRequest) {
            self.data = data
        }
    }
}
