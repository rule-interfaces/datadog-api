public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetSortBy: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var orderBy: [Datadog.WidgetSortOrderBy]?

        public init(count: Int64? = nil, orderBy: [Datadog.WidgetSortOrderBy]? = nil) {
            self.count = count
            self.orderBy = orderBy
        }
    }
}
