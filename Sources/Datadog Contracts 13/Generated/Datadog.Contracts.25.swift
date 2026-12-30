import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationQueues: AnnotationQueues.Interface, Sendable {
        public protocol Interface {
            var annotatedInteractions: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions { get }
            var annotations: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations { get }
            var interactions: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions { get }
            var labelSchema: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueuesResponse
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Create) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueResponse
            func update(queueId: String, _ request: DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Update) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueResponse
            func delete(queueId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/annotation-queues"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/annotation-queues"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Update.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/llm-obs/v1/annotation-queues"
        \.queueId
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("queueIds")
        public var queueIds: [String]?

        public init(projectId: String? = nil, queueIds: [String]? = nil) {
            self.projectId = projectId
            self.queueIds = queueIds
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueDataRequest

        public init(data: Datadog.LLMObsAnnotationQueueDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueUpdateDataRequest

        public init(data: Datadog.LLMObsAnnotationQueueUpdateDataRequest) {
            self.data = data
        }
    }
}
