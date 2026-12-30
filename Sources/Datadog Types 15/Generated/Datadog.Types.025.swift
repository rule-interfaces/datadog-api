public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.TagRuleUpdateData.TypeValue
        public var attributes: Datadog.TagRuleUpdateAttributes?

        public init(id: String, type: Datadog.TagRuleUpdateData.TypeValue, attributes: Datadog.TagRuleUpdateAttributes? = nil) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TagRuleUpdateData.TypeValue {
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

extension Datadog.TagRuleUpdateData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagRule
        case tagPolicy
        case other(String)
    }
}
