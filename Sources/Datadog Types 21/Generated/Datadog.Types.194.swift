import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRulesResponseDataItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ListRulesResponseDataItem.TypeValue.rule)
        public let type: Datadog.ListRulesResponseDataItem.TypeValue
        public var attributes: Datadog.RuleAttributes?
        public var id: String?
        public var relationships: Datadog.RelationshipToRule?

        public init(attributes: Datadog.RuleAttributes? = nil, id: String? = nil, relationships: Datadog.RelationshipToRule? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .rule
        }

        private init(type: Datadog.ListRulesResponseDataItem.TypeValue, attributes: Datadog.RuleAttributes?, id: String?, relationships: Datadog.RelationshipToRule?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ListRulesResponseDataItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListRulesResponseDataItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
