public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotatedInteractionsDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotatedInteractionsDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotatedInteractionsDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .annotatedInteractions
        }

        private init(attributes: Datadog.LLMObsAnnotatedInteractionsDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotatedInteractionsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotatedInteractionsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotatedInteractionsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotatedInteractions = "annotated_interactions"
    }
}
