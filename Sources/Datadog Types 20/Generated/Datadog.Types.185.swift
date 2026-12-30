public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationSettingsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ControlNotificationSettingsAttributes
        public var id: String
        public let type: Datadog.ControlNotificationSettingsData.TypeValue

        public init(attributes: Datadog.ControlNotificationSettingsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .controlNotificationSettings
        }

        private init(attributes: Datadog.ControlNotificationSettingsAttributes, id: String, type: Datadog.ControlNotificationSettingsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ControlNotificationSettingsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ControlNotificationSettingsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case controlNotificationSettings = "control_notification_settings"
    }
}
