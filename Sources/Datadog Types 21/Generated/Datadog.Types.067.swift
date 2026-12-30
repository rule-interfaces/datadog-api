import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorNotificationRuleAttributes
        @Absent(Datadog.MonitorNotificationRuleCreateRequestData.TypeValue.monitorNotificationRule)
        public let type: Datadog.MonitorNotificationRuleCreateRequestData.TypeValue

        public init(attributes: Datadog.MonitorNotificationRuleAttributes) {
            self.attributes = attributes
            self.type = .monitorNotificationRule
        }

        private init(attributes: Datadog.MonitorNotificationRuleAttributes, type: Datadog.MonitorNotificationRuleCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MonitorNotificationRuleCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorNotificationRuleCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorNotificationRule = "monitor-notification-rule"
    }
}
