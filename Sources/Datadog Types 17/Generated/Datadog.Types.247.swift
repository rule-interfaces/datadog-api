public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactSessions: Hashable, Sendable, JSON.Coded {
        public var distinctCount: Int64
        public var top: [Datadog.IssueImpactSession]

        public init(distinctCount: Int64, top: [Datadog.IssueImpactSession]) {
            self.distinctCount = distinctCount
            self.top = top
        }
    }
}
