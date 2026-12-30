public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotificationRuleAttributes
        public var id: String
        public let type: Datadog.NotificationRule.TypeValue

        public init(attributes: Datadog.NotificationRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationRules
        }

        private init(attributes: Datadog.NotificationRuleAttributes, id: String, type: Datadog.NotificationRule.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NotificationRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
