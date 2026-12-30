public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSourceFramingCharacterDelimited: Hashable, Sendable, JSON.Coded {
        public var delimiter: String
        public let method: Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited.Method

        public init(delimiter: String) {
            self.delimiter = delimiter
            self.method = .characterDelimited
        }

        private init(delimiter: String, method: Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited.Method) {
            self.delimiter = delimiter
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingCharacterDelimited {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case characterDelimited = "character_delimited"
    }
}
