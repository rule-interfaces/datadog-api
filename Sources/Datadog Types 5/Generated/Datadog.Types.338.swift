public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep.TypeValue

        public init() {
            self.type = .alwaysKeep
        }

        private init(type: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdAlwaysKeep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alwaysKeep = "always_keep"
    }
}
