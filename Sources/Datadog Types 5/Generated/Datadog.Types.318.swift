public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSourceFramingBytes: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketSourceFramingBytes.Method

        public init() {
            self.method = .bytes
        }

        private init(method: Datadog.ObservabilityPipelineSocketSourceFramingBytes.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingBytes.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingBytes {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytes
    }
}
