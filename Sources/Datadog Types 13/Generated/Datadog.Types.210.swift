public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSerie: Hashable, Sendable, JSON.Coded {
        public var groupTags: [String]?
        public var queryIndex: Int64?
        public var unit: [Datadog.ProductAnalyticsUnit]?

        public init(groupTags: [String]? = nil, queryIndex: Int64? = nil, unit: [Datadog.ProductAnalyticsUnit]? = nil) {
            self.groupTags = groupTags
            self.queryIndex = queryIndex
            self.unit = unit
        }
    }
}
