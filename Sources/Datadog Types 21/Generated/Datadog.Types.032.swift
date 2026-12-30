public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderDataRequest: Hashable, Sendable, JSON.Coded {
        public var relationships: Datadog.IncidentResponderRelationshipsRequest
        public let type: Datadog.IncidentResponderDataRequest.TypeValue

        public init(relationships: Datadog.IncidentResponderRelationshipsRequest) {
            self.relationships = relationships
            self.type = .incidentResponders
        }

        private init(relationships: Datadog.IncidentResponderRelationshipsRequest, type: Datadog.IncidentResponderDataRequest.TypeValue) {
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentResponderDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentResponderDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentResponders = "incident_responders"
    }
}
