public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDataAttributes: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.ObservabilityPipelineConfig
        public var name: String

        public init(config: Datadog.ObservabilityPipelineConfig, name: String) {
            self.config = config
            self.name = name
        }
    }
}
