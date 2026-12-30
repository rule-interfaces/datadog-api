public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketDestinationFramingNewlineDelimited: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited.Method

        public init() {
            self.method = .newlineDelimited
        }

        private init(method: Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingNewlineDelimited {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newlineDelimited = "newline_delimited"
    }
}
