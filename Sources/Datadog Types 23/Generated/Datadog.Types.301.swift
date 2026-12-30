public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneySearch: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var nodeObjects: [String: Datadog.ProductAnalyticsBaseQuery]
        public var filters: Datadog.ProductAnalyticsJourneySearchFilters?
        public var joinKeys: Datadog.ProductAnalyticsJoinKeys?

        public init(
            expression: String,
            nodeObjects: [String: Datadog.ProductAnalyticsBaseQuery],
            filters: Datadog.ProductAnalyticsJourneySearchFilters? = nil,
            joinKeys: Datadog.ProductAnalyticsJoinKeys? = nil
        ) {
            self.expression = expression
            self.nodeObjects = nodeObjects
            self.filters = filters
            self.joinKeys = joinKeys
        }
    }
}
