public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPipelineUpdateAttributes
        public var id: String
        public let type: Datadog.EventPipelineUpdateData.TypeValue

        public init(attributes: Datadog.EventPipelineUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .eventPipeline
        }

        private init(attributes: Datadog.EventPipelineUpdateAttributes, id: String, type: Datadog.EventPipelineUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EventPipelineUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventPipeline = "event_pipeline"
    }
}
