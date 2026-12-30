public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsByTraceDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotatedInteractionsByTraceDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotatedInteractionsByTraceDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .annotatedInteractionsByTrace
        }

        private init(attributes: Datadog.LLMObsAnnotatedInteractionsByTraceDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotatedInteractionsByTraceDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotatedInteractionsByTrace = "annotated_interactions_by_trace"
    }
}
