public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleValidationRequestAttributes
        public let type: Datadog.SecurityIaCCustomRuleValidationRequestData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRuleValidationRequestAttributes) {
            self.attributes = attributes
            self.type = .iacCustomRuleValidationRequest
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleValidationRequestAttributes, type: Datadog.SecurityIaCCustomRuleValidationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRuleValidationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleValidationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRuleValidationRequest = "iac_custom_rule_validation_request"
    }
}
