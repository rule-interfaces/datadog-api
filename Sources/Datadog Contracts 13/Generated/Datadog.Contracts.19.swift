public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotatedInteractions: AnnotatedInteractions.Interface, Sendable {
        public protocol Interface {
            func get(queueId: String) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionsResponse
            func get(
                queueId: String,
                interactionId: String,
                _ query: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.Request.GetQueueIdInteractionIdQuery
            ) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "annotated-interactions"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueIdInteractionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "annotated-interactions"
        \.interactionId
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.Request.GetQueueIdInteractionIdQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQueueIdInteractionIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int32?
        public var cursor: String?

        public init(limit: Int32? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}
