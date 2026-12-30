public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleAttributes
        public var id: String
        public let type: Datadog.SecurityIaCCustomRuleData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRules
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleAttributes, id: String, type: Datadog.SecurityIaCCustomRuleData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRules = "iac_custom_rules"
    }
}
