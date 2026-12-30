import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotatedInteractions: AnnotatedInteractions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionsByTraceResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/annotated-interactions"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Request.GetQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("contentIds")
        public var contentIds: [String]
        public var offset: Int32?
        public var limit: Int32?

        public init(contentIds: [String], offset: Int32? = nil, limit: Int32? = nil) {
            self.contentIds = contentIds
            self.offset = offset
            self.limit = limit
        }
    }
}
