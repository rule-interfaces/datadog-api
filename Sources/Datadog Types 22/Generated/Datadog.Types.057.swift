public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleDataCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SeverityModifierRuleAttributesCreate
        public let type: Datadog.SeverityModifierRuleDataCreate.TypeValue

        public init(attributes: Datadog.SeverityModifierRuleAttributesCreate) {
            self.attributes = attributes
            self.type = .severityModifierRules
        }

        private init(attributes: Datadog.SeverityModifierRuleAttributesCreate, type: Datadog.SeverityModifierRuleDataCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SeverityModifierRuleDataCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityModifierRuleDataCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case severityModifierRules = "severity_modifier_rules"
    }
}
