public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineParseJSONProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var field: String
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineParseJSONProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, field: String, id: String, include: String, displayName: String? = nil) {
            self.enabled = enabled
            self.field = field
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .parseJson
        }

        private init(enabled: Bool, field: String, id: String, include: String, type: Datadog.ObservabilityPipelineParseJSONProcessor.TypeValue, displayName: String?) {
            self.enabled = enabled
            self.field = field
            self.id = id
            self.include = include
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineParseJSONProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineParseJSONProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parseJson = "parse_json"
    }
}
