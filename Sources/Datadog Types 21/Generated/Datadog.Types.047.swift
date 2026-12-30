public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueDataAttributesRequest
        public let type: Datadog.LLMObsAnnotationQueueDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueDataAttributesRequest) {
            self.attributes = attributes
            self.type = .queues
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueDataAttributesRequest, type: Datadog.LLMObsAnnotationQueueDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queues
    }
}
