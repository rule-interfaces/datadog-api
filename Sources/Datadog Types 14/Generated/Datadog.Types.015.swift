public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleCreateAttributes
        public let type: Datadog.SecurityIaCCustomRuleCreateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.SecurityIaCCustomRuleCreateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRules
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleCreateAttributes, type: Datadog.SecurityIaCCustomRuleCreateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SecurityIaCCustomRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRules = "iac_custom_rules"
    }
}
