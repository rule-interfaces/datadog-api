public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardRegexRuleAttributes: Hashable, Sendable, JSON.Coded {
        public let ruleType: Datadog.SensitiveDataScannerStandardRegexRuleAttributes.RuleType
        public var description: String?
        public var excludedNamespaces: [String]?
        public var includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration?
        public var isEnabled: Bool?
        public var name: String?
        public var namespaces: [String]?
        public var priority: Datadog.SensitiveDataScannerStandardRegexRuleAttributes.Priority?
        public var suppressions: Datadog.SensitiveDataScannerSuppressions?
        public var tags: [String]?
        public var textReplacement: Datadog.SensitiveDataScannerTextReplacement?

        public init(
            description: String? = nil,
            excludedNamespaces: [String]? = nil,
            includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration? = nil,
            isEnabled: Bool? = nil,
            name: String? = nil,
            namespaces: [String]? = nil,
            priority: Datadog.SensitiveDataScannerStandardRegexRuleAttributes.Priority? = nil,
            suppressions: Datadog.SensitiveDataScannerSuppressions? = nil,
            tags: [String]? = nil,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement? = nil
        ) {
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
            self.ruleType = .regexStandardRule
        }

        private init(
            ruleType: Datadog.SensitiveDataScannerStandardRegexRuleAttributes.RuleType,
            description: String?,
            excludedNamespaces: [String]?,
            includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration?,
            isEnabled: Bool?,
            name: String?,
            namespaces: [String]?,
            priority: Datadog.SensitiveDataScannerStandardRegexRuleAttributes.Priority?,
            suppressions: Datadog.SensitiveDataScannerSuppressions?,
            tags: [String]?,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement?
        ) {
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

extension Datadog.SensitiveDataScannerStandardRegexRuleAttributes.Priority {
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

extension Datadog.SensitiveDataScannerStandardRegexRuleAttributes.RuleType {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerStandardRegexRuleAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Datadog.SensitiveDataScannerStandardRegexRuleAttributes {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regexStandardRule = "regex_standard_rule"
    }
}
