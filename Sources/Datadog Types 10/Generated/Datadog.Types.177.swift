public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationEventSetting: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var eventType: String
        public var targets: [Datadog.ControlNotificationTarget]

        public init(enabled: Bool, eventType: String, targets: [Datadog.ControlNotificationTarget]) {
            self.enabled = enabled
            self.eventType = eventType
            self.targets = targets
        }
    }
}
