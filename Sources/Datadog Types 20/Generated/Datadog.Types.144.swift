public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseNotificationRuleAttributes
        public var id: String
        public let type: Datadog.CaseNotificationRule.TypeValue

        public init(attributes: Datadog.CaseNotificationRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationRule
        }

        private init(attributes: Datadog.CaseNotificationRuleAttributes, id: String, type: Datadog.CaseNotificationRule.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CaseNotificationRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseNotificationRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRule = "notification_rule"
    }
}
