public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelsByCanonicalListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayModelsByCanonicalResource]

        public init(data: [Datadog.AiGatewayModelsByCanonicalResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSpecData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ObservabilityPipelineDataAttributes
        public var type: String

        public init(attributes: Datadog.ObservabilityPipelineDataAttributes, type: String) {
            self.attributes = attributes
            self.type = type
        }
    }
}
