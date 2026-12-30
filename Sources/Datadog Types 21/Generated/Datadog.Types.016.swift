public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentHandleAttributesRequest
        public let type: Datadog.IncidentHandleDataRequest.TypeValue
        public var id: String?
        public var relationships: Datadog.IncidentHandleRelationshipsRequest?

        public init(attributes: Datadog.IncidentHandleAttributesRequest, id: String? = nil, relationships: Datadog.IncidentHandleRelationshipsRequest? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentsHandles
        }

        private init(attributes: Datadog.IncidentHandleAttributesRequest, type: Datadog.IncidentHandleDataRequest.TypeValue, id: String?, relationships: Datadog.IncidentHandleRelationshipsRequest?) {
            self.attributes = attributes
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentHandleDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentHandleDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsHandles = "incidents_handles"
    }
}
