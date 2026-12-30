public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TagRuleCreateAttributes
        public var type: Datadog.TagRuleCreateData.TypeValue

        public init(attributes: Datadog.TagRuleCreateAttributes, type: Datadog.TagRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TagRuleCreateData.TypeValue {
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

extension Datadog.TagRuleCreateData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagRule
        case tagPolicy
        case other(String)
    }
}
