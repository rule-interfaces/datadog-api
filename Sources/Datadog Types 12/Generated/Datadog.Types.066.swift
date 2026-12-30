public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRulePatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var condition: Datadog.IncidentRuleQueryCondition?
        public var conditions: [Datadog.IncidentRuleCondition]?
        public var enabled: Bool?
        public var taskPayload: String?
        public var trigger: Datadog.IncidentRulePatchDataAttributesRequest.Trigger?

        public init(
            condition: Datadog.IncidentRuleQueryCondition? = nil,
            conditions: [Datadog.IncidentRuleCondition]? = nil,
            enabled: Bool? = nil,
            taskPayload: String? = nil,
            trigger: Datadog.IncidentRulePatchDataAttributesRequest.Trigger? = nil
        ) {
            self.condition = condition
            self.conditions = conditions
            self.enabled = enabled
            self.taskPayload = taskPayload
            self.trigger = trigger
        }
    }
}

extension Datadog.IncidentRulePatchDataAttributesRequest.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incident_saved_trigger": .incidentSavedTrigger
            case "incident_created_trigger": .incidentCreatedTrigger
            case "incident_modified_trigger": .incidentModifiedTrigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incidentSavedTrigger: "incident_saved_trigger"
        case .incidentCreatedTrigger: "incident_created_trigger"
        case .incidentModifiedTrigger: "incident_modified_trigger"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentRulePatchDataAttributesRequest {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incidentSavedTrigger
        case incidentCreatedTrigger
        case incidentModifiedTrigger
        case other(String)
    }
}
