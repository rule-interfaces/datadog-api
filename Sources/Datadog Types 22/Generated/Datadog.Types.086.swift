import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRuleUpdate: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerRuleUpdate.TypeValue.sensitiveDataScannerRule)
        public let type: Datadog.SensitiveDataScannerRuleUpdate.TypeValue
        public var attributes: Datadog.SensitiveDataScannerRuleAttributes?
        public var id: String?
        public var relationships: Datadog.SensitiveDataScannerRuleRelationships?

        public init(attributes: Datadog.SensitiveDataScannerRuleAttributes? = nil, id: String? = nil, relationships: Datadog.SensitiveDataScannerRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerRule
        }

        private init(
            type: Datadog.SensitiveDataScannerRuleUpdate.TypeValue,
            attributes: Datadog.SensitiveDataScannerRuleAttributes?,
            id: String?,
            relationships: Datadog.SensitiveDataScannerRuleRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerRuleUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerRuleUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerRule = "sensitive_data_scanner_rule"
    }
}
