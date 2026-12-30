public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsByRetentionOrgs: Hashable, Sendable, JSON.Coded {
        public var usage: [Datadog.LogsByRetentionOrgUsage]?

        public init(usage: [Datadog.LogsByRetentionOrgUsage]? = nil) {
            self.usage = usage
        }
    }
}
