public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesResponseSeries: Hashable, Sendable, JSON.Coded {
        public var groupTags: [String]?
        public var queryIndex: Int32?
        public var unit: [Datadog.Unit?]?

        public init(groupTags: [String]? = nil, queryIndex: Int32? = nil, unit: [Datadog.Unit?]? = nil) {
            self.groupTags = groupTags
            self.queryIndex = queryIndex
            self.unit = unit
        }
    }
}
