public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int32?
        public var sort: Datadog.EventsGroupBySort?

        public init(facet: String, limit: Int32? = nil, sort: Datadog.EventsGroupBySort? = nil) {
            self.facet = facet
            self.limit = limit
            self.sort = sort
        }
    }
}
