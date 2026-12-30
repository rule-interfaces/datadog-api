public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSpikeProtectionProcessorThresholdOverride: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.ObservabilityPipelineFieldValue]
        public var minimalThreshold: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThreshold

        public init(fields: [Datadog.ObservabilityPipelineFieldValue], minimalThreshold: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThreshold) {
            self.fields = fields
            self.minimalThreshold = minimalThreshold
        }
    }
}
