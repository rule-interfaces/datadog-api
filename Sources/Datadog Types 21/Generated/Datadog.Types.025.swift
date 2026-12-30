public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentStatusDataAttributesRequest
        public var relationships: Datadog.IncidentStatusRelationshipsRequest
        public let type: Datadog.IncidentStatusDataRequest.TypeValue

        public init(attributes: Datadog.IncidentStatusDataAttributesRequest, relationships: Datadog.IncidentStatusRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentStatuses
        }

        private init(attributes: Datadog.IncidentStatusDataAttributesRequest, relationships: Datadog.IncidentStatusRelationshipsRequest, type: Datadog.IncidentStatusDataRequest.TypeValue) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentStatusDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentStatusDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentStatuses = "incident_statuses"
    }
}
