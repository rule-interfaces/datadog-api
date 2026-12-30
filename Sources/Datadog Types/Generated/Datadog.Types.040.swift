public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipeline: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ObservabilityPipelineData

        public init(data: Datadog.ObservabilityPipelineData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ObservabilityPipelineDataAttributes
        public var id: String
        public var type: String

        public init(attributes: Datadog.ObservabilityPipelineDataAttributes, id: String, type: String) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
