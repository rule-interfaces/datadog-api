public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkAssigneeUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var assignee: String
        public var version: Int64?

        public init(assignee: String, version: Int64? = nil) {
            self.assignee = assignee
            self.version = version
        }
    }
}
