public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var entriesToAdd: [Datadog.MetricServerFilteringEntryInput]?
        public var entriesToRemove: [Datadog.MetricServerFilteringEntryInput]?
        public var name: String?

        public init(entriesToAdd: [Datadog.MetricServerFilteringEntryInput]? = nil, entriesToRemove: [Datadog.MetricServerFilteringEntryInput]? = nil, name: String? = nil) {
            self.entriesToAdd = entriesToAdd
            self.entriesToRemove = entriesToRemove
            self.name = name
        }
    }
}
