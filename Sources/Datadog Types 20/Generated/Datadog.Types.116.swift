public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFindingNotificationRuleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateFindingNotificationRuleAttributes
        public let type: Datadog.CreateFindingNotificationRuleData.TypeValue

        public init(attributes: Datadog.CreateFindingNotificationRuleAttributes) {
            self.attributes = attributes
            self.type = .notificationRules
        }

        private init(attributes: Datadog.CreateFindingNotificationRuleAttributes, type: Datadog.CreateFindingNotificationRuleData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateFindingNotificationRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateFindingNotificationRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
