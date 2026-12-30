public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleRevisionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityIaCCustomRuleRevisionAttributes
        public var id: String
        public let type: Datadog.SecurityIaCCustomRuleRevisionData.TypeValue

        public init(attributes: Datadog.SecurityIaCCustomRuleRevisionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .iacCustomRuleRevisions
        }

        private init(attributes: Datadog.SecurityIaCCustomRuleRevisionAttributes, id: String, type: Datadog.SecurityIaCCustomRuleRevisionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityIaCCustomRuleRevisionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityIaCCustomRuleRevisionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iacCustomRuleRevisions = "iac_custom_rule_revisions"
    }
}
