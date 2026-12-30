public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineOrderUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPipelineOrderAttributes
        public let type: Datadog.EventPipelineOrderUpdateData.TypeValue

        public init(attributes: Datadog.EventPipelineOrderAttributes) {
            self.attributes = attributes
            self.type = .eventPipelineOrder
        }

        private init(attributes: Datadog.EventPipelineOrderAttributes, type: Datadog.EventPipelineOrderUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.EventPipelineOrderUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineOrderUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventPipelineOrder = "event_pipeline_order"
    }
}
