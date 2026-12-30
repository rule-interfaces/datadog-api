public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallNotificationRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var channel: Datadog.OnCallNotificationRuleChannelRelationship?

        public init(channel: Datadog.OnCallNotificationRuleChannelRelationship? = nil) {
            self.channel = channel
        }
    }
}
