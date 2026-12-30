import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ApplicationSecurityWafCustomRuleData.TypeValue.customRule)
        public let type: Datadog.ApplicationSecurityWafCustomRuleData.TypeValue
        public var attributes: Datadog.ApplicationSecurityWafCustomRuleAttributes?
        public var id: String?

        public init(attributes: Datadog.ApplicationSecurityWafCustomRuleAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customRule
        }

        private init(type: Datadog.ApplicationSecurityWafCustomRuleData.TypeValue, attributes: Datadog.ApplicationSecurityWafCustomRuleAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafCustomRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRule = "custom_rule"
    }
}
