public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerStandardPatternAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var includedKeywords: [String]?
        public var name: String?
        public var pattern: String?
        public var priority: Int64?
        public var suppressions: Datadog.SensitiveDataScannerSuppressions?
        public var tags: [String]?

        public init(
            description: String? = nil,
            includedKeywords: [String]? = nil,
            name: String? = nil,
            pattern: String? = nil,
            priority: Int64? = nil,
            suppressions: Datadog.SensitiveDataScannerSuppressions? = nil,
            tags: [String]? = nil
        ) {
            self.description = description
            self.includedKeywords = includedKeywords
            self.name = name
            self.pattern = pattern
            self.priority = priority
            self.suppressions = suppressions
            self.tags = tags
        }
    }
}
