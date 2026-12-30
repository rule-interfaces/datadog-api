public import Datadog_Types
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
    public struct Interactions: Interactions.Interface, Sendable {
        public protocol Interface {
            var delete: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete { get }
            func callAsFunction(
                queueId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueInteractionsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "interactions"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueInteractionsDataRequest

        public init(data: Datadog.LLMObsAnnotationQueueInteractionsDataRequest) {
            self.data = data
        }
    }
}
