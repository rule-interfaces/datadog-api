public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAgentFilteringRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var entriesToAdd: [Datadog.MetricAgentFilteringEntryInput]?
        public var entriesToRemove: [Datadog.MetricAgentFilteringEntryInput]?
        public var name: String?

        public init(entriesToAdd: [Datadog.MetricAgentFilteringEntryInput]? = nil, entriesToRemove: [Datadog.MetricAgentFilteringEntryInput]? = nil, name: String? = nil) {
            self.entriesToAdd = entriesToAdd
            self.entriesToRemove = entriesToRemove
            self.name = name
        }
    }
}
