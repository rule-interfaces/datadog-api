public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationRuleParametersDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var selectors: Datadog.Selectors
        public var targets: [String]
        public var enabled: Bool?
        public var routing: Datadog.NotificationRuleRouting?
        public var timeAggregation: Int64?

        public init(name: String, selectors: Datadog.Selectors, targets: [String], enabled: Bool? = nil, routing: Datadog.NotificationRuleRouting? = nil, timeAggregation: Int64? = nil) {
            self.name = name
            self.selectors = selectors
            self.targets = targets
            self.enabled = enabled
            self.routing = routing
            self.timeAggregation = timeAggregation
        }
    }
}
