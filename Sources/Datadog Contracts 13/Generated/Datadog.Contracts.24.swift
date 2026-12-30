public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LabelSchema: LabelSchema.Interface, Sendable {
        public protocol Interface {
            func get(queueId: String) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueLabelSchemaResponse
            func replace(
                queueId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueLabelSchemaResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "label-schema"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        "label-schema"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Request.Replace.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData

        public init(data: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData) {
            self.data = data
        }
    }
}
