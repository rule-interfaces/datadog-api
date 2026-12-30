public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPipelineCreateAttributes
        public let type: Datadog.EventPipelineCreateData.TypeValue

        public init(attributes: Datadog.EventPipelineCreateAttributes) {
            self.attributes = attributes
            self.type = .eventPipeline
        }

        private init(attributes: Datadog.EventPipelineCreateAttributes, type: Datadog.EventPipelineCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.EventPipelineCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventPipeline = "event_pipeline"
    }
}
