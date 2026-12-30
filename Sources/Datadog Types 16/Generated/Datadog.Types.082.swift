public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationRuleParametersData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateNotificationRuleParametersDataAttributes
        public let type: Datadog.CreateNotificationRuleParametersData.TypeValue

        public init(attributes: Datadog.CreateNotificationRuleParametersDataAttributes) {
            self.attributes = attributes
            self.type = .notificationRules
        }

        private init(attributes: Datadog.CreateNotificationRuleParametersDataAttributes, type: Datadog.CreateNotificationRuleParametersData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateNotificationRuleParametersData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateNotificationRuleParametersData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
