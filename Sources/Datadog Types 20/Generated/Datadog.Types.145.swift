public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AutomationRuleAttributes
        public var id: String
        public let type: Datadog.AutomationRule.TypeValue
        public var relationships: Datadog.AutomationRuleRelationships?

        public init(attributes: Datadog.AutomationRuleAttributes, id: String, relationships: Datadog.AutomationRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .rule
        }

        private init(attributes: Datadog.AutomationRuleAttributes, id: String, type: Datadog.AutomationRule.TypeValue, relationships: Datadog.AutomationRuleRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.AutomationRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AutomationRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
