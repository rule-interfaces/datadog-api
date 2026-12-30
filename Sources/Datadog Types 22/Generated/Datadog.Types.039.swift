public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityWafCustomRuleCreateAttributes
        public let type: Datadog.ApplicationSecurityWafCustomRuleCreateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityWafCustomRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .customRule
        }

        private init(attributes: Datadog.ApplicationSecurityWafCustomRuleCreateAttributes, type: Datadog.ApplicationSecurityWafCustomRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafCustomRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRule = "custom_rule"
    }
}
