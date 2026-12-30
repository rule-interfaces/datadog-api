public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRulePublishData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRulePublishAttributes
        public var id: String
        public let type: Datadog.SecurityIaCCustomRulePublishData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRulePublishAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRules
        }

        private init(attributes: Datadog.SecurityIaCCustomRulePublishAttributes, id: String, type: Datadog.SecurityIaCCustomRulePublishData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRulePublishData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRulePublishData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRules = "iac_custom_rules"
    }
}
