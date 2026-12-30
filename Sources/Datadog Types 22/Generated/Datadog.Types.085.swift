public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerRuleCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SensitiveDataScannerRuleAttributes
        public var relationships: Datadog.SensitiveDataScannerRuleRelationships
        public let type: Datadog.SensitiveDataScannerRuleCreate.TypeValue

        public init(attributes: Datadog.SensitiveDataScannerRuleAttributes, relationships: Datadog.SensitiveDataScannerRuleRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .sensitiveDataScannerRule
        }

        private init(attributes: Datadog.SensitiveDataScannerRuleAttributes, relationships: Datadog.SensitiveDataScannerRuleRelationships, type: Datadog.SensitiveDataScannerRuleCreate.TypeValue) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.SensitiveDataScannerRuleCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerRuleCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerRule = "sensitive_data_scanner_rule"
    }
}
