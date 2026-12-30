public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IssueImpactedAccounts
        public var meta: Datadog.IssueImpactedMeta

        public init(data: Datadog.IssueImpactedAccounts, meta: Datadog.IssueImpactedMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
