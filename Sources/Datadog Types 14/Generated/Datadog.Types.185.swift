public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationCountsAttributes: Hashable, Sendable, JSON.Coded {
        public var counts: [Datadog.SecurityAgentInvestigationCount]

        public init(counts: [Datadog.SecurityAgentInvestigationCount]) {
            self.counts = counts
        }
    }
}
