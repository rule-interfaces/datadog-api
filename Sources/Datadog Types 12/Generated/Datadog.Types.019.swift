public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationQueueInteractionsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .interactions
        }

        private init(attributes: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataAttributesRequest, type: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case interactions
    }
}
