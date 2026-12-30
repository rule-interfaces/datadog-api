public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactView: Hashable, Sendable, JSON.Coded {
        public var affected: Datadog.IssueImpactViewCounts
        public var errorCounts: Datadog.IssueImpactErrorCounts
        public var name: String
        public var significant: Bool
        public var baseline: Datadog.IssueImpactViewCounts?

        public init(affected: Datadog.IssueImpactViewCounts, errorCounts: Datadog.IssueImpactErrorCounts, name: String, significant: Bool, baseline: Datadog.IssueImpactViewCounts? = nil) {
            self.affected = affected
            self.errorCounts = errorCounts
            self.name = name
            self.significant = significant
            self.baseline = baseline
        }
    }
}
