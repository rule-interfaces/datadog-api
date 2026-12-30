public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesetRequestDataAttributesRulesItemsReferenceTable: Hashable, Sendable, JSON.Coded {
        public var fieldPairs: [Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTableFieldPairsItems]
        public var sourceKeys: [String]
        public var tableName: String
        public var caseInsensitivity: Bool?
        public var ifNotExists: Bool?
        public var ifTagExists: Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTable.IfTagExists?

        public init(
            fieldPairs: [Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTableFieldPairsItems],
            sourceKeys: [String],
            tableName: String,
            caseInsensitivity: Bool? = nil,
            ifNotExists: Bool? = nil,
            ifTagExists: Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTable.IfTagExists? = nil
        ) {
            self.fieldPairs = fieldPairs
            self.sourceKeys = sourceKeys
            self.tableName = tableName
            self.caseInsensitivity = caseInsensitivity
            self.ifNotExists = ifNotExists
            self.ifTagExists = ifTagExists
        }
    }
}

extension Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTable.IfTagExists {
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

extension Datadog.UpdateRulesetRequestDataAttributesRulesItemsReferenceTable {
    public enum IfTagExists: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case doNotApply
        case replace
        case other(String)
    }
}
