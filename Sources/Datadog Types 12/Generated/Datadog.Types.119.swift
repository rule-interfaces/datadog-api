public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricServerFilteringRuleReplaceAttributes: Hashable, Sendable, JSON.Coded {
        public var entries: [Datadog.MetricServerFilteringEntryInput]
        public var name: String?

        public init(entries: [Datadog.MetricServerFilteringEntryInput], name: String? = nil) {
            self.entries = entries
            self.name = name
        }
    }
}
