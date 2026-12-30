public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewFindingNotificationRuleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PreviewFindingNotificationRuleAttributes
        public let type: Datadog.PreviewFindingNotificationRuleData.TypeValue

        public init(attributes: Datadog.PreviewFindingNotificationRuleAttributes) {
            self.attributes = attributes
            self.type = .notificationRules
        }

        private init(attributes: Datadog.PreviewFindingNotificationRuleAttributes, type: Datadog.PreviewFindingNotificationRuleData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PreviewFindingNotificationRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PreviewFindingNotificationRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
