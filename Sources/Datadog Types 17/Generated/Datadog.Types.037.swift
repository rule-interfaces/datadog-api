public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentRuleDataAttributesRequest
        public let type: Datadog.IncidentRuleDataRequest.TypeValue

        public init(attributes: Datadog.IncidentRuleDataAttributesRequest) {
            self.attributes = attributes
            self.type = .incidentRules
        }

        private init(attributes: Datadog.IncidentRuleDataAttributesRequest, type: Datadog.IncidentRuleDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentRuleDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentRuleDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentRules = "incident_rules"
    }
}
