public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueInteractionsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesRequest
        public let type: Datadog.LLMObsAnnotationQueueInteractionsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .interactions
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueInteractionsDataAttributesRequest, type: Datadog.LLMObsAnnotationQueueInteractionsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueInteractionsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueInteractionsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case interactions
    }
}
