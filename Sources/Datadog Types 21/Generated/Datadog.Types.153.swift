public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueLabelSchemaData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationQueueLabelSchemaAttributes
        public var id: String
        public let type: Datadog.LLMObsAnnotationQueueLabelSchemaData.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationQueueLabelSchemaAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .queues
        }

        private init(attributes: Datadog.LLMObsAnnotationQueueLabelSchemaAttributes, id: String, type: Datadog.LLMObsAnnotationQueueLabelSchemaData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationQueueLabelSchemaData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationQueueLabelSchemaData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queues
    }
}
