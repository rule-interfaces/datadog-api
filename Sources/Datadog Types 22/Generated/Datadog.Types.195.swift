import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetRuleIncludedItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerTargetRuleIncludedItem.TypeValue.sensitiveDataScannerRule)
        public let type: Datadog.SensitiveDataScannerTargetRuleIncludedItem.TypeValue
        public var attributes: Datadog.SensitiveDataScannerTargetRuleAttributes?
        public var id: String?
        public var relationships: Datadog.SensitiveDataScannerTargetRuleRelationships?

        public init(attributes: Datadog.SensitiveDataScannerTargetRuleAttributes? = nil, id: String? = nil, relationships: Datadog.SensitiveDataScannerTargetRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerRule
        }

        private init(
            type: Datadog.SensitiveDataScannerTargetRuleIncludedItem.TypeValue,
            attributes: Datadog.SensitiveDataScannerTargetRuleAttributes?,
            id: String?,
            relationships: Datadog.SensitiveDataScannerTargetRuleRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerTargetRuleIncludedItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerTargetRuleIncludedItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerRule = "sensitive_data_scanner_rule"
    }
}
