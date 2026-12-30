public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSourceFramingNewlineDelimited: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited.Method

        public init() {
            self.method = .newlineDelimited
        }

        private init(method: Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingNewlineDelimited {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newlineDelimited = "newline_delimited"
    }
}
