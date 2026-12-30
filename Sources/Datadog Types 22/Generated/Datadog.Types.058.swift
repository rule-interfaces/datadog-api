public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleDataUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SeverityModifierRuleAttributesCreate
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SeverityModifierRuleDataUpdate.TypeValue

        public init(attributes: Datadog.SeverityModifierRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .severityModifierRules
        }

        private init(attributes: Datadog.SeverityModifierRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.SeverityModifierRuleDataUpdate.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SeverityModifierRuleDataUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityModifierRuleDataUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case severityModifierRules = "severity_modifier_rules"
    }
}
