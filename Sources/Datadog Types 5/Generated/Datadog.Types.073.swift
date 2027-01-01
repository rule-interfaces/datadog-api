public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilteringRuleMutationAttributes: Hashable, Sendable, JSON.Coded {
        public var filteredOutEntriesCount: Int64
        public var filteredOutEntriesMessage: String?

        public init(filteredOutEntriesCount: Int64, filteredOutEntriesMessage: String? = nil) {
            self.filteredOutEntriesCount = filteredOutEntriesCount
            self.filteredOutEntriesMessage = filteredOutEntriesMessage
        }
    }
}
