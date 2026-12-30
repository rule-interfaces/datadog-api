public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var entries: [Datadog.MetricAgentFilteringEntryInput]
        public var name: String

        public init(entries: [Datadog.MetricAgentFilteringEntryInput], name: String) {
            self.entries = entries
            self.name = name
        }
    }
}
