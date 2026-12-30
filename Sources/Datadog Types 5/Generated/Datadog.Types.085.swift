public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRulePagination: Hashable, Sendable, JSON.Coded {
        public var totalFilteredCount: Int64

        public init(totalFilteredCount: Int64) {
            self.totalFilteredCount = totalFilteredCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAllTagsAttributes: Hashable, Sendable, JSON.Coded {
        public var ingestedTags: [String]?
        public var tags: [String]?

        public init(ingestedTags: [String]? = nil, tags: [String]? = nil) {
            self.ingestedTags = ingestedTags
            self.tags = tags
        }
    }
}
