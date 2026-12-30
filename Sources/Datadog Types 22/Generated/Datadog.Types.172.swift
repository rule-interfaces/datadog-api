public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SeverityModifierRuleAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SeverityModifierRuleDataResponse.TypeValue

        public init(attributes: Datadog.SeverityModifierRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .severityModifierRules
        }

        private init(attributes: Datadog.SeverityModifierRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.SeverityModifierRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SeverityModifierRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityModifierRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case severityModifierRules = "severity_modifier_rules"
    }
}
