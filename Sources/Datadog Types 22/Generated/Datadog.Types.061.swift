public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFindingNotificationRuleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateFindingNotificationRuleAttributes
        public var id: String
        public let type: Datadog.UpdateFindingNotificationRuleData.TypeValue

        public init(attributes: Datadog.UpdateFindingNotificationRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationRules
        }

        private init(attributes: Datadog.UpdateFindingNotificationRuleAttributes, id: String, type: Datadog.UpdateFindingNotificationRuleData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UpdateFindingNotificationRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateFindingNotificationRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
