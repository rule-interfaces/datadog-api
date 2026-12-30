public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleRelationshipsCreatedBy: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorNotificationRuleRelationshipsCreatedByData?

        public init(data: Datadog.MonitorNotificationRuleRelationshipsCreatedByData? = nil) {
            self.data = data
        }
    }
}
