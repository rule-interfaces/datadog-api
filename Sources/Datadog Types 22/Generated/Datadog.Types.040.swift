public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityWafCustomRuleUpdateAttributes
        public let type: Datadog.ApplicationSecurityWafCustomRuleUpdateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityWafCustomRuleUpdateAttributes) {
            self.attributes = attributes
            self.type = .customRule
        }

        private init(attributes: Datadog.ApplicationSecurityWafCustomRuleUpdateAttributes, type: Datadog.ApplicationSecurityWafCustomRuleUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafCustomRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRule = "custom_rule"
    }
}
