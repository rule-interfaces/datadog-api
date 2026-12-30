public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var excludedNamespaces: [String]?
        public var includedKeywordConfiguration: Datadog.SensitiveDataScannerIncludedKeywordConfiguration?
        public var isEnabled: Bool?
        public var name: String?
        public var namespaces: [String]?
        public var pattern: String?
        public var priority: Int64?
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
            pattern: String? = nil,
            priority: Int64? = nil,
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
            self.pattern = pattern
            self.priority = priority
            self.suppressions = suppressions
            self.tags = tags
            self.textReplacement = textReplacement
        }
    }
}
