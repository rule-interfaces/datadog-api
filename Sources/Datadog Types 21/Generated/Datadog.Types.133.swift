public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentStatusDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentStatusDataResponse.TypeValue
        public var relationships: Datadog.IncidentStatusRelationshipsResponse?

        public init(attributes: Datadog.IncidentStatusDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.IncidentStatusRelationshipsResponse? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentStatuses
        }

        private init(
            attributes: Datadog.IncidentStatusDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentStatusDataResponse.TypeValue,
            relationships: Datadog.IncidentStatusRelationshipsResponse?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentStatusDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentStatusDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentStatuses = "incident_statuses"
    }
}
