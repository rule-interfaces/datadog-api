import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonitorNotificationRuleData.TypeValue.monitorNotificationRule)
        public let type: Datadog.MonitorNotificationRuleData.TypeValue
        public var attributes: Datadog.MonitorNotificationRuleResponseAttributes?
        public var id: String?
        public var relationships: Datadog.MonitorNotificationRuleRelationships?

        public init(attributes: Datadog.MonitorNotificationRuleResponseAttributes? = nil, id: String? = nil, relationships: Datadog.MonitorNotificationRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .monitorNotificationRule
        }

        private init(
            type: Datadog.MonitorNotificationRuleData.TypeValue,
            attributes: Datadog.MonitorNotificationRuleResponseAttributes?,
            id: String?,
            relationships: Datadog.MonitorNotificationRuleRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.MonitorNotificationRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorNotificationRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorNotificationRule = "monitor-notification-rule"
    }
}
