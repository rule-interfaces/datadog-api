public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CaseNotificationRuleUpdate.TypeValue
        public var attributes: Datadog.CaseNotificationRuleAttributes?

        public init(attributes: Datadog.CaseNotificationRuleAttributes? = nil) {
            self.attributes = attributes
            self.type = .notificationRule
        }

        private init(type: Datadog.CaseNotificationRuleUpdate.TypeValue, attributes: Datadog.CaseNotificationRuleAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CaseNotificationRuleUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseNotificationRuleUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRule = "notification_rule"
    }
}
