public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOnCallNotificationRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OnCallNotificationRuleData]?
        public var included: [Datadog.NotificationChannelData]?

        public init(data: [Datadog.OnCallNotificationRuleData]? = nil, included: [Datadog.NotificationChannelData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
