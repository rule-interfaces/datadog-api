public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueInteractionsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotationQueueInteractionsDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .interactions
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotationQueueInteractionsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueInteractionsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueInteractionsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case interactions
    }
}
