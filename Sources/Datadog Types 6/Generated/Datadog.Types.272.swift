public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentResponderData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToIncidentResponderData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incidentResponders
        }

        private init(id: String, type: Datadog.RelationshipToIncidentResponderData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToIncidentResponderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToIncidentResponderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentResponders = "incident_responders"
    }
}
