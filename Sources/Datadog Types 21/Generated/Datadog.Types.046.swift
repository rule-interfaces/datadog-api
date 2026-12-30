public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueLabelSchemaUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateAttributes
        public let type: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateAttributes) {
            self.attributes = attributes
            self.type = .queues
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateAttributes, type: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queues
    }
}
