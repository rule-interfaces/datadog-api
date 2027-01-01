public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var groups: [Datadog.CaseAggregateGroup]
        public var total: Double

        public init(groups: [Datadog.CaseAggregateGroup], total: Double) {
            self.groups = groups
            self.total = total
        }
    }
}
