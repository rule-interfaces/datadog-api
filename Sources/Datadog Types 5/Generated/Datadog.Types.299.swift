public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketDestinationFramingBytes: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketDestinationFramingBytes.Method

        public init() {
            self.method = .bytes
        }

        private init(method: Datadog.ObservabilityPipelineSocketDestinationFramingBytes.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingBytes.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingBytes {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytes
    }
}
