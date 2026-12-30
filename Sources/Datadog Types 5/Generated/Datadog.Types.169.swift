public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleCondition: Hashable, Sendable, JSON.Coded {
        public var recipients: [String]
        public var scope: String

        public init(recipients: [String], scope: String) {
            self.recipients = recipients
            self.scope = scope
        }
    }
}
