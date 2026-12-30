public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationSettingsUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ControlNotificationSettingsUpdateData.TypeValue
        public var attributes: Datadog.ControlNotificationSettingsUpdateAttributes?

        public init(attributes: Datadog.ControlNotificationSettingsUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .controlNotificationSettings
        }

        private init(type: Datadog.ControlNotificationSettingsUpdateData.TypeValue, attributes: Datadog.ControlNotificationSettingsUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ControlNotificationSettingsUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ControlNotificationSettingsUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case controlNotificationSettings = "control_notification_settings"
    }
}
