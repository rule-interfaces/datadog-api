public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerMachineLearningRuleAttributes: Hashable, Sendable, JSON.Coded {
        public let ruleType: Datadog.SensitiveDataScannerMachineLearningRuleAttributes.RuleType
        public var description: String?
        public var excludedNamespaces: [String]?
        public var isEnabled: Bool?
        public var name: String?
        public var namespaces: [String]?
        public var priority: Datadog.SensitiveDataScannerMachineLearningRuleAttributes.Priority?
        public var suppressions: Datadog.SensitiveDataScannerSuppressions?
        public var tags: [String]?
        public var textReplacement: Datadog.SensitiveDataScannerTextReplacement?

        public init(
            description: String? = nil,
            excludedNamespaces: [String]? = nil,
            isEnabled: Bool? = nil,
            name: String? = nil,
            namespaces: [String]? = nil,
            priority: Datadog.SensitiveDataScannerMachineLearningRuleAttributes.Priority? = nil,
            suppressions: Datadog.SensitiveDataScannerSuppressions? = nil,
            tags: [String]? = nil,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement? = nil
        ) {
            self.description = description
            self.excludedNamespaces = excludedNamespaces
            self.isEnabled = isEnabled
            self.name = name
            self.namespaces = namespaces
            self.priority = priority
            self.suppressions = suppressions
            self.tags = tags
            self.textReplacement = textReplacement
            self.ruleType = .machineLearningStandardRule
        }

        private init(
            ruleType: Datadog.SensitiveDataScannerMachineLearningRuleAttributes.RuleType,
            description: String?,
            excludedNamespaces: [String]?,
            isEnabled: Bool?,
            name: String?,
            namespaces: [String]?,
            priority: Datadog.SensitiveDataScannerMachineLearningRuleAttributes.Priority?,
            suppressions: Datadog.SensitiveDataScannerSuppressions?,
            tags: [String]?,
            textReplacement: Datadog.SensitiveDataScannerTextReplacement?
        ) {
            self.ruleType = ruleType
            self.description = description
            self.excludedNamespaces = excludedNamespaces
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

extension Datadog.SensitiveDataScannerMachineLearningRuleAttributes.Priority {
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

extension Datadog.SensitiveDataScannerMachineLearningRuleAttributes.RuleType {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerMachineLearningRuleAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Datadog.SensitiveDataScannerMachineLearningRuleAttributes {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineLearningStandardRule = "machine_learning_standard_rule"
    }
}
