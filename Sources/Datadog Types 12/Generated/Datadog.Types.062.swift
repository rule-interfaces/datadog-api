public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleArrayMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.IncidentNotificationRuleArrayMetaPage?

        public init(pagination: Datadog.IncidentNotificationRuleArrayMetaPage? = nil) {
            self.pagination = pagination
        }
    }
}
