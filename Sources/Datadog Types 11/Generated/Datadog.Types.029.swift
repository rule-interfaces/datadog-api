public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentImpactCreateAttributes
        public let type: Datadog.IncidentImpactCreateData.TypeValue

        public init(attributes: Datadog.IncidentImpactCreateAttributes) {
            self.attributes = attributes
            self.type = .incidentImpacts
        }

        private init(attributes: Datadog.IncidentImpactCreateAttributes, type: Datadog.IncidentImpactCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentImpactCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImpactCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentImpacts = "incident_impacts"
    }
}
