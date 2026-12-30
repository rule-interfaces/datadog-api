public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactPatchData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.IncidentImpactPatchData.TypeValue
        public var attributes: Datadog.IncidentImpactPatchAttributes?

        public init(attributes: Datadog.IncidentImpactPatchAttributes? = nil) {
            self.attributes = attributes
            self.type = .incidentImpacts
        }

        private init(type: Datadog.IncidentImpactPatchData.TypeValue, attributes: Datadog.IncidentImpactPatchAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentImpactPatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImpactPatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentImpacts = "incident_impacts"
    }
}
