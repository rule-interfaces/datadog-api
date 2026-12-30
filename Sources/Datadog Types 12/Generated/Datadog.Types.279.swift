public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsByRetentionOrgUsage: Hashable, Sendable, JSON.Coded {
        public var usage: [Datadog.LogsRetentionSumUsage]?

        public init(usage: [Datadog.LogsRetentionSumUsage]? = nil) {
            self.usage = usage
        }
    }
}
