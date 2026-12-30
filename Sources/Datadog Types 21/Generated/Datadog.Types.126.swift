public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentHandleAttributesResponse
        public var id: String
        public let type: Datadog.IncidentHandleDataResponse.TypeValue
        public var relationships: Datadog.IncidentHandleRelationships?

        public init(attributes: Datadog.IncidentHandleAttributesResponse, id: String, relationships: Datadog.IncidentHandleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentsHandles
        }

        private init(attributes: Datadog.IncidentHandleAttributesResponse, id: String, type: Datadog.IncidentHandleDataResponse.TypeValue, relationships: Datadog.IncidentHandleRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentHandleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentHandleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsHandles = "incidents_handles"
    }
}
