public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentIntegrationMetadataResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentIntegrationMetadataResponseData.TypeValue
        public var attributes: Datadog.IncidentIntegrationMetadataAttributes?
        public var relationships: Datadog.IncidentIntegrationRelationships?

        public init(id: String, attributes: Datadog.IncidentIntegrationMetadataAttributes? = nil, relationships: Datadog.IncidentIntegrationRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentIntegrations
        }

        private init(
            id: String,
            type: Datadog.IncidentIntegrationMetadataResponseData.TypeValue,
            attributes: Datadog.IncidentIntegrationMetadataAttributes?,
            relationships: Datadog.IncidentIntegrationRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentIntegrationMetadataResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentIntegrationMetadataResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentIntegrations = "incident_integrations"
    }
}
