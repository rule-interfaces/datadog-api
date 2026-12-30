public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerCustomRegexRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public let ruleType: Datadog.SensitiveDataScannerCustomRegexRuleAttributes.RuleType
        public var description: String?
        public var excludedNamespaces: [String]?
        public var includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration?
        public var isEnabled: Bool?
        public var name: String?
        public var namespaces: [String]?
        public var priority: Datadog.SensitiveDataScannerCustomRegexRuleAttributes.Priority?
        public var suppressions: Datadog.SensitiveDataScannerSuppressions?
        public var tags: [String]?
        public var textReplacement: Datadog.SensitiveDataScannerTextReplacement?

        public init(
            pattern: String,
            description: String? = nil,
            excludedNamespaces: [String]? = nil,
            includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration? = nil,
            isEnabled: Bool? = nil,
            name: String? = nil,
            namespaces: [String]? = nil,
            priority: Datadog.SensitiveDataScannerCustomRegexRuleAttributes.Priority? = nil,
            suppressions: Datadog.SensitiveDataScannerSuppressions? = nil,
            tags: [String]? = nil,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement? = nil
        ) {
            self.pattern = pattern
            self.description = description
            self.excludedNamespaces = excludedNamespaces
            self.includedKeywordConfiguration = includedKeywordConfiguration
            self.isEnabled = isEnabled
            self.name = name
            self.namespaces = namespaces
            self.priority = priority
            self.suppressions = suppressions
            self.tags = tags
            self.textReplacement = textReplacement
            self.ruleType = .regexCustomRule
        }

        private init(
            pattern: String,
            ruleType: Datadog.SensitiveDataScannerCustomRegexRuleAttributes.RuleType,
            description: String?,
            excludedNamespaces: [String]?,
            includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration?,
            isEnabled: Bool?,
            name: String?,
            namespaces: [String]?,
            priority: Datadog.SensitiveDataScannerCustomRegexRuleAttributes.Priority?,
            suppressions: Datadog.SensitiveDataScannerSuppressions?,
            tags: [String]?,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement?
        ) {
            self.pattern = pattern
            self.ruleType = ruleType
            self.description = description
            self.excludedNamespaces = excludedNamespaces
            self.includedKeywordConfiguration = includedKeywordConfiguration
            self.isEnabled = isEnabled
            self.name = name
            self.namespaces = namespaces
            self.priority = priority
            self.suppressions = suppressions
            self.tags = tags
            self.textReplacement = textReplacement
        }
    }
}

extension Datadog.SensitiveDataScannerCustomRegexRuleAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerCustomRegexRuleAttributes.RuleType {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerCustomRegexRuleAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Datadog.SensitiveDataScannerCustomRegexRuleAttributes {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regexCustomRule = "regex_custom_rule"
    }
}
