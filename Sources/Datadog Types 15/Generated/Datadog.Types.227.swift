public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesetRequestDataAttributesRulesItemsQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var addition: Datadog.UpdateRulesetRequestDataAttributesRulesItemsQueryAddition?
        public var caseInsensitivity: Bool?
        public var ifNotExists: Bool?
        public var ifTagExists: Datadog.UpdateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists?

        public init(
            query: String,
            addition: Datadog.UpdateRulesetRequestDataAttributesRulesItemsQueryAddition? = nil,
            caseInsensitivity: Bool? = nil,
            ifNotExists: Bool? = nil,
            ifTagExists: Datadog.UpdateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists? = nil
        ) {
            self.query = query
            self.addition = addition
            self.caseInsensitivity = caseInsensitivity
            self.ifNotExists = ifNotExists
            self.ifTagExists = ifTagExists
        }
    }
}

extension Datadog.UpdateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "do_not_apply": .doNotApply
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .doNotApply: "do_not_apply"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Datadog.UpdateRulesetRequestDataAttributesRulesItemsQuery {
    public enum IfTagExists: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case doNotApply
        case replace
        case other(String)
    }
}
