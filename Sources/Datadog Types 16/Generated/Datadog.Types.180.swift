public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleRevision: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomRuleRevisionAttributes
        public var id: String
        public let type: Datadog.CustomRuleRevision.TypeValue

        public init(attributes: Datadog.CustomRuleRevisionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customRuleRevision
        }

        private init(attributes: Datadog.CustomRuleRevisionAttributes, id: String, type: Datadog.CustomRuleRevision.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomRuleRevision.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomRuleRevision {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRuleRevision = "custom_rule_revision"
    }
}
