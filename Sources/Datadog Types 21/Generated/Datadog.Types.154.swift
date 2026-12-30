public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueDataAttributesResponse
        public var id: String
        public let type: Datadog.LLMObsAnnotationQueueDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .queues
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueDataAttributesResponse, id: String, type: Datadog.LLMObsAnnotationQueueDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queues
    }
}
