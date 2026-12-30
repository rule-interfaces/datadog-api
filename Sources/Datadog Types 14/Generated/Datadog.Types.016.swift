public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleUpdateAttributes
        public var id: String
        public let type: Datadog.SecurityIaCCustomRuleUpdateData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRuleUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRules
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleUpdateAttributes, id: String, type: Datadog.SecurityIaCCustomRuleUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRules = "iac_custom_rules"
    }
}
