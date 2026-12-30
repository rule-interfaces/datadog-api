public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamNotificationRuleAttributes
        public let type: Datadog.TeamNotificationRule.TypeValue
        public var id: String?

        public init(attributes: Datadog.TeamNotificationRuleAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .teamNotificationRules
        }

        private init(attributes: Datadog.TeamNotificationRuleAttributes, type: Datadog.TeamNotificationRule.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.TeamNotificationRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamNotificationRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamNotificationRules = "team_notification_rules"
    }
}
