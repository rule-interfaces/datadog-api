public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseNotificationRuleCreateAttributes
        public let type: Datadog.CaseNotificationRuleCreate.TypeValue

        public init(attributes: Datadog.CaseNotificationRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .notificationRule
        }

        private init(attributes: Datadog.CaseNotificationRuleCreateAttributes, type: Datadog.CaseNotificationRuleCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseNotificationRuleCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseNotificationRuleCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRule = "notification_rule"
    }
}
