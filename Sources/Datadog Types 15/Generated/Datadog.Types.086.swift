public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleScoreData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagRuleScoreAttributes
        public var id: String
        public var type: Datadog.TagRuleScoreData.TypeValue

        public init(attributes: Datadog.TagRuleScoreAttributes, id: String, type: Datadog.TagRuleScoreData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TagRuleScoreData.TypeValue {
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

extension Datadog.TagRuleScoreData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagRuleScore
        case tagPolicyScore
        case other(String)
    }
}
