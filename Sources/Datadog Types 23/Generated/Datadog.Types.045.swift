public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentIntegrationMetadataCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentIntegrationMetadataAttributes
        public let type: Datadog.IncidentIntegrationMetadataCreateData.TypeValue

        public init(attributes: Datadog.IncidentIntegrationMetadataAttributes) {
            self.attributes = attributes
            self.type = .incidentIntegrations
        }

        private init(attributes: Datadog.IncidentIntegrationMetadataAttributes, type: Datadog.IncidentIntegrationMetadataCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentIntegrationMetadataCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentIntegrationMetadataCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentIntegrations = "incident_integrations"
    }
}
