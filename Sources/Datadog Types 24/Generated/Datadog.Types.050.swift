public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentNotificationTemplateResponseData
        public var included: [Datadog.IncidentNotificationTemplateIncludedItems]?

        public init(data: Datadog.IncidentNotificationTemplateResponseData, included: [Datadog.IncidentNotificationTemplateIncludedItems]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
