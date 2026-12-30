public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationSettingsAttributes: Hashable, Sendable, JSON.Coded {
        public var eventSettings: [Datadog.ControlNotificationEventSetting]

        public init(eventSettings: [Datadog.ControlNotificationEventSetting]) {
            self.eventSettings = eventSettings
        }
    }
}
