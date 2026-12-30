public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagRuleAttributes
        public var id: String
        public var type: Datadog.TagRuleData.TypeValue
        public var relationships: Datadog.TagRuleRelationships?

        public init(attributes: Datadog.TagRuleAttributes, id: String, type: Datadog.TagRuleData.TypeValue, relationships: Datadog.TagRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.TagRuleData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tag_rule": .tagRule
            case "tag_policy": .tagPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tagRule: "tag_rule"
        case .tagPolicy: "tag_policy"
        case .other(let value): value
        }
    }
}

extension Datadog.TagRuleData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagRule
        case tagPolicy
        case other(String)
    }
}
