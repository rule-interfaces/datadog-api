public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionVersions: Hashable, Sendable, JSON.Coded {
        public var changes: [Datadog.VersionHistoryUpdate]?
        public var suppression: Datadog.SecurityMonitoringSuppressionAttributes?

        public init(changes: [Datadog.VersionHistoryUpdate]? = nil, suppression: Datadog.SecurityMonitoringSuppressionAttributes? = nil) {
            self.changes = changes
            self.suppression = suppression
        }
    }
}
