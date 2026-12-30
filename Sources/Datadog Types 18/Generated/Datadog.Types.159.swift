public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.MonitorNotificationRuleRelationshipsCreatedBy?

        public init(createdBy: Datadog.MonitorNotificationRuleRelationshipsCreatedBy? = nil) {
            self.createdBy = createdBy
        }
    }
}
