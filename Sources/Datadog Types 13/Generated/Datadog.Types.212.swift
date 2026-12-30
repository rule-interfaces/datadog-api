public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var target: Datadog.ProductAnalyticsRetentionGroupBy.Target
        public var limit: Int64?
        public var shouldExcludeMissing: Bool?
        public var sort: Datadog.ProductAnalyticsGroupBySort?
        public var source: String?

        public init(
            facet: String,
            target: Datadog.ProductAnalyticsRetentionGroupBy.Target,
            limit: Int64? = nil,
            shouldExcludeMissing: Bool? = nil,
            sort: Datadog.ProductAnalyticsGroupBySort? = nil,
            source: String? = nil
        ) {
            self.facet = facet
            self.target = target
            self.limit = limit
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
            self.source = source
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGroupBy.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cohort": .cohort
            case "return_period": .returnPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cohort: "cohort"
        case .returnPeriod: "return_period"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsRetentionGroupBy {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cohort
        case returnPeriod
        case other(String)
    }
}
