public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationResultData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleValidationResultAttributes
        public var id: String
        public let type: Datadog.SecurityIaCCustomRuleValidationResultData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRuleValidationResultAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRuleValidationResult
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleValidationResultAttributes, id: String, type: Datadog.SecurityIaCCustomRuleValidationResultData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRuleValidationResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleValidationResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRuleValidationResult = "iac_custom_rule_validation_result"
    }
}
