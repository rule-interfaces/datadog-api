public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsByRetention: Hashable, Sendable, JSON.Coded {
        public var orgs: Datadog.LogsByRetentionOrgs?
        public var usage: [Datadog.LogsRetentionAggSumUsage]?
        public var usageByMonth: Datadog.LogsByRetentionMonthlyUsage?

        public init(orgs: Datadog.LogsByRetentionOrgs? = nil, usage: [Datadog.LogsRetentionAggSumUsage]? = nil, usageByMonth: Datadog.LogsByRetentionMonthlyUsage? = nil) {
            self.orgs = orgs
            self.usage = usage
            self.usageByMonth = usageByMonth
        }
    }
}
