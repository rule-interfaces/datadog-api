public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRulePageLinks: Hashable, Sendable, JSON.Coded {
        public var first: String
        public var last: String
        public var `self`: String
        public var next: String?
        public var prev: String?

        public init(first: String, last: String, self _self: String, next: String? = nil, prev: String? = nil) {
            self.first = first
            self.last = last
            self.`self` = _self
            self.next = next
            self.prev = prev
        }
    }
}
