public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketDestinationFramingCharacterDelimited: Hashable, Sendable, JSON.Coded {
        public var delimiter: String
        public let method: Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited.Method

        public init(delimiter: String) {
            self.delimiter = delimiter
            self.method = .characterDelimited
        }

        private init(delimiter: String, method: Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited.Method) {
            self.delimiter = delimiter
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketDestinationFramingCharacterDelimited {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case characterDelimited = "character_delimited"
    }
}
