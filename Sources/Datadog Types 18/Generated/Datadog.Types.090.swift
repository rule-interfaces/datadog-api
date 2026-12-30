public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var computes: [Datadog.RecommendationsAggregateCompute]
        public var filter: String?
        public var from: String?
        public var groupBy: [Datadog.RecommendationsAggregateGroupBy]?
        public var scope: Datadog.RecommendationsAggregateRequestAttributes.Scope?
        public var to: String?
        public var view: String?

        public init(
            computes: [Datadog.RecommendationsAggregateCompute],
            filter: String? = nil,
            from: String? = nil,
            groupBy: [Datadog.RecommendationsAggregateGroupBy]? = nil,
            scope: Datadog.RecommendationsAggregateRequestAttributes.Scope? = nil,
            to: String? = nil,
            view: String? = nil
        ) {
            self.computes = computes
            self.filter = filter
            self.from = from
            self.groupBy = groupBy
            self.scope = scope
            self.to = to
            self.view = view
        }
    }
}

extension Datadog.RecommendationsAggregateRequestAttributes.Scope {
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

extension Datadog.RecommendationsAggregateRequestAttributes {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ccm
        case experiment
        case empty
        case other(String)
    }
}
