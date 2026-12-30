public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorAlertTrigger: Hashable, Sendable, JSON.Coded {
        public var monitorAlertTrigger: Datadog.MonitorAlertTriggerAttributes
        public let type: Datadog.MonitorAlertTrigger.TypeValue

        public init(monitorAlertTrigger: Datadog.MonitorAlertTriggerAttributes) {
            self.monitorAlertTrigger = monitorAlertTrigger
            self.type = .monitorAlertTrigger
        }

        private init(monitorAlertTrigger: Datadog.MonitorAlertTriggerAttributes, type: Datadog.MonitorAlertTrigger.TypeValue) {
            self.monitorAlertTrigger = monitorAlertTrigger
            self.type = type
        }
    }
}

extension Datadog.MonitorAlertTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorAlertTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorAlertTrigger = "monitor_alert_trigger"
    }
}
