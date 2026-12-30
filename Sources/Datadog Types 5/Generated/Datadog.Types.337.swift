public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes: Hashable, Sendable, JSON.Coded {
        public var bytes: Int64
        public let type: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes.TypeValue

        public init(bytes: Int64) {
            self.bytes = bytes
            self.type = .threshold
        }

        private init(bytes: Int64, type: Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes.TypeValue) {
            self.bytes = bytes
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSpikeProtectionProcessorMinimalThresholdBytes {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threshold
    }
}
