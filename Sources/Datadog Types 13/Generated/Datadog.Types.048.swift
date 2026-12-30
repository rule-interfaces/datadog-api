public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsFilterRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var from: String?
        public var projection: [String]?
        public var scope: Datadog.RecommendationsFilterRequestDataAttributes.Scope?
        public var sort: [Datadog.RecommendationsFilterRequestSortItems]?
        public var to: String?
        public var view: String?

        public init(
            filter: String? = nil,
            from: String? = nil,
            projection: [String]? = nil,
            scope: Datadog.RecommendationsFilterRequestDataAttributes.Scope? = nil,
            sort: [Datadog.RecommendationsFilterRequestSortItems]? = nil,
            to: String? = nil,
            view: String? = nil
        ) {
            self.filter = filter
            self.from = from
            self.projection = projection
            self.scope = scope
            self.sort = sort
            self.to = to
            self.view = view
        }
    }
}

extension Datadog.RecommendationsFilterRequestDataAttributes.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ccm": .ccm
            case "experiment": .experiment
            case "*": .empty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ccm: "ccm"
        case .experiment: "experiment"
        case .empty: "*"
        case .other(let value): value
        }
    }
}

extension Datadog.RecommendationsFilterRequestDataAttributes {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ccm
        case experiment
        case empty
        case other(String)
    }
}
