public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleScoreRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.TagRuleScoreRelationshipData.TypeValue

        public init(id: String, type: Datadog.TagRuleScoreRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TagRuleScoreRelationshipData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tag_rule_score": .tagRuleScore
            case "tag_policy_score": .tagPolicyScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tagRuleScore: "tag_rule_score"
        case .tagPolicyScore: "tag_policy_score"
        case .other(let value): value
        }
    }
}

extension Datadog.TagRuleScoreRelationshipData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagRuleScore
        case tagPolicyScore
        case other(String)
    }
}
