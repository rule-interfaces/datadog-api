public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotatedInteractionDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotatedInteractionDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotatedInteractionDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .annotatedInteractions
        }

        private init(attributes: Datadog.LLMObsAnnotatedInteractionDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotatedInteractionDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotatedInteractionDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotatedInteractions = "annotated_interactions"
    }
}
