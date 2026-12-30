public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchNotificationRuleParametersDataAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var name: String?
        public var routing: Datadog.NotificationRuleRouting?
        public var selectors: Datadog.Selectors?
        public var targets: [String]?
        public var timeAggregation: Int64?
        public var version: Int64?

        public init(
            enabled: Bool? = nil,
            name: String? = nil,
            routing: Datadog.NotificationRuleRouting? = nil,
            selectors: Datadog.Selectors? = nil,
            targets: [String]? = nil,
            timeAggregation: Int64? = nil,
            version: Int64? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.routing = routing
            self.selectors = selectors
            self.targets = targets
            self.timeAggregation = timeAggregation
            self.version = version
        }
    }
}
