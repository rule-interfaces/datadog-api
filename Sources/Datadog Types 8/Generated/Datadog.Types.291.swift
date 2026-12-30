public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationSeries: Hashable, Sendable, JSON.Coded {
        public var groupTags: [String]
        public var label: String
        public var queryIndex: Int64

        public init(groupTags: [String], label: String, queryIndex: Int64) {
            self.groupTags = groupTags
            self.label = label
            self.queryIndex = queryIndex
        }
    }
}
