public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineOrderData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPipelineOrderAttributes
        public var id: String
        public let type: Datadog.EventPipelineOrderData.TypeValue

        public init(attributes: Datadog.EventPipelineOrderAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .eventPipelineOrder
        }

        private init(attributes: Datadog.EventPipelineOrderAttributes, id: String, type: Datadog.EventPipelineOrderData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EventPipelineOrderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineOrderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventPipelineOrder = "event_pipeline_order"
    }
}
