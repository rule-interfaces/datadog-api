public import Datadog_Types
public import Datadog_Types_12
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(queueId: String, _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "interactions/delete"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest

        public init(data: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest) {
            self.data = data
        }
    }
}
