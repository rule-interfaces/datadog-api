public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataAttributesRulesItemsMapping: Hashable, Sendable, JSON.Coded {
        public var destinationKey: String
        public var sourceKeys: [String]
        public var ifNotExists: Bool?
        public var ifTagExists: Datadog.DataAttributesRulesItemsMapping.IfTagExists?

        public init(destinationKey: String, sourceKeys: [String], ifNotExists: Bool? = nil, ifTagExists: Datadog.DataAttributesRulesItemsMapping.IfTagExists? = nil) {
            self.destinationKey = destinationKey
            self.sourceKeys = sourceKeys
            self.ifNotExists = ifNotExists
            self.ifTagExists = ifTagExists
        }
    }
}

extension Datadog.DataAttributesRulesItemsMapping.IfTagExists {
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

extension Datadog.DataAttributesRulesItemsMapping {
    public enum IfTagExists: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case doNotApply
        case replace
        case other(String)
    }
}
