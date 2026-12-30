import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorNotificationRuleAttributes
        public var id: String
        @Absent(Datadog.MonitorNotificationRuleUpdateRequestData.TypeValue.monitorNotificationRule)
        public let type: Datadog.MonitorNotificationRuleUpdateRequestData.TypeValue

        public init(attributes: Datadog.MonitorNotificationRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorNotificationRule
        }

        private init(attributes: Datadog.MonitorNotificationRuleAttributes, id: String, type: Datadog.MonitorNotificationRuleUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MonitorNotificationRuleUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorNotificationRuleUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorNotificationRule = "monitor-notification-rule"
    }
}
