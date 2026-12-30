public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchNotificationRuleParametersData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchNotificationRuleParametersDataAttributes
        public var id: String
        public let type: Datadog.PatchNotificationRuleParametersData.TypeValue

        public init(attributes: Datadog.PatchNotificationRuleParametersDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationRules
        }

        private init(attributes: Datadog.PatchNotificationRuleParametersDataAttributes, id: String, type: Datadog.PatchNotificationRuleParametersData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PatchNotificationRuleParametersData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchNotificationRuleParametersData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationRules = "notification_rules"
    }
}
