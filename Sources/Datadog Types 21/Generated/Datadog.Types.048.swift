public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueUpdateDataAttributesRequest
        public let type: Datadog.LLMObsAnnotationQueueUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueUpdateDataAttributesRequest) {
            self.attributes = attributes
            self.type = .queues
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueUpdateDataAttributesRequest, type: Datadog.LLMObsAnnotationQueueUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queues
    }
}
