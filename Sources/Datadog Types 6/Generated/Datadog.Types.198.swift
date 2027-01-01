public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentPostmortemData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToIncidentPostmortemData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incidentPostmortems
        }

        private init(id: String, type: Datadog.RelationshipToIncidentPostmortemData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToIncidentPostmortemData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToIncidentPostmortemData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentPostmortems = "incident_postmortems"
    }
}
