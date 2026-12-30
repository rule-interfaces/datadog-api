public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceNotificationSettingsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GovernanceNotificationSettingsAttributes
        public var id: String
        public let type: Datadog.GovernanceNotificationSettingsData.TypeValue

        public init(attributes: Datadog.GovernanceNotificationSettingsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .governanceNotificationSettings
        }

        private init(attributes: Datadog.GovernanceNotificationSettingsAttributes, id: String, type: Datadog.GovernanceNotificationSettingsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GovernanceNotificationSettingsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceNotificationSettingsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceNotificationSettings = "governance_notification_settings"
    }
}
