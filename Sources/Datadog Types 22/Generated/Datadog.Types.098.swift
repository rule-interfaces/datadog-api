public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamNotificationRule]?
        public var meta: Datadog.TeamNotificationRulesResponseMeta?

        public init(data: [Datadog.TeamNotificationRule]? = nil, meta: Datadog.TeamNotificationRulesResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
