public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSourceFramingChunkedGelf: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf.Method

        public init() {
            self.method = .chunkedGelf
        }

        private init(method: Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingChunkedGelf {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chunkedGelf = "chunked_gelf"
    }
}
