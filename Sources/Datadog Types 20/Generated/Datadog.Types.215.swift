public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FindingNotificationRuleAttributes
        public var id: String
        public let type: Datadog.FindingNotificationRule.TypeValue

        public init(attributes: Datadog.FindingNotificationRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationRules
        }

        private init(attributes: Datadog.FindingNotificationRuleAttributes, id: String, type: Datadog.FindingNotificationRule.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FindingNotificationRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FindingNotificationRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
