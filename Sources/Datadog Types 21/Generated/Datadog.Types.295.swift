public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineParseGrokProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineParseGrokProcessor.TypeValue
        public var disableLibraryRules: Bool?
        public var displayName: String?
        public var field: String?
        public var rules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleItem]?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            disableLibraryRules: Bool? = nil,
            displayName: String? = nil,
            field: String? = nil,
            rules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleItem]? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.disableLibraryRules = disableLibraryRules
            self.displayName = displayName
            self.field = field
            self.rules = rules
            self.type = .parseGrok
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineParseGrokProcessor.TypeValue,
            disableLibraryRules: Bool?,
            displayName: String?,
            field: String?,
            rules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleItem]?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.type = type
            self.disableLibraryRules = disableLibraryRules
            self.displayName = displayName
            self.field = field
            self.rules = rules
        }
    }
}

extension Datadog.ObservabilityPipelineParseGrokProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineParseGrokProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parseGrok = "parse_grok"
    }
}
