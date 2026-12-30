public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceNotificationSettingsUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GovernanceNotificationSettingsUpdateData.TypeValue
        public var attributes: Datadog.GovernanceNotificationSettingsUpdateAttributes?

        public init(attributes: Datadog.GovernanceNotificationSettingsUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .governanceNotificationSettings
        }

        private init(type: Datadog.GovernanceNotificationSettingsUpdateData.TypeValue, attributes: Datadog.GovernanceNotificationSettingsUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GovernanceNotificationSettingsUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceNotificationSettingsUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceNotificationSettings = "governance_notification_settings"
    }
}
