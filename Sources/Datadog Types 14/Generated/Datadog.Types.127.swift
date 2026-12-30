public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalAssigneeUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var assignee: Datadog.SecurityMonitoringTriageUser
        public var version: Int64?

        public init(assignee: Datadog.SecurityMonitoringTriageUser, version: Int64? = nil) {
            self.assignee = assignee
            self.version = version
        }
    }
}
