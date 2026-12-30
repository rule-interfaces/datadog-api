public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceNotificationSettingsAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentNotificationsEnabled: Bool

        public init(assignmentNotificationsEnabled: Bool) {
            self.assignmentNotificationsEnabled = assignmentNotificationsEnabled
        }
    }
}
