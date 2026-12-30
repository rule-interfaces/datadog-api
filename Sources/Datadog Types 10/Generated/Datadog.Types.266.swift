public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRulesetRequestDataAttributesRulesItemsQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var addition: Datadog.CreateRulesetRequestDataAttributesRulesItemsQueryAddition?
        public var caseInsensitivity: Bool?
        public var ifNotExists: Bool?
        public var ifTagExists: Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists?

        public init(
            query: String,
            addition: Datadog.CreateRulesetRequestDataAttributesRulesItemsQueryAddition? = nil,
            caseInsensitivity: Bool? = nil,
            ifNotExists: Bool? = nil,
            ifTagExists: Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists? = nil
        ) {
            self.query = query
            self.addition = addition
            self.caseInsensitivity = caseInsensitivity
            self.ifNotExists = ifNotExists
            self.ifTagExists = ifTagExists
        }
    }
}

extension Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery.IfTagExists {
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

extension Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery {
    public enum IfTagExists: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case doNotApply
        case replace
        case other(String)
    }
}
