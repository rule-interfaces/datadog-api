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
    public struct IncidentTimestampOverrideDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTimestampOverrideDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentTimestampOverrideDataResponse.TypeValue
        public var relationships: Datadog.IncidentTimestampOverrideRelationships?

        public init(
            attributes: Datadog.IncidentTimestampOverrideDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentTimestampOverrideRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentsTimestampOverrides
        }

        private init(
            attributes: Datadog.IncidentTimestampOverrideDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentTimestampOverrideDataResponse.TypeValue,
            relationships: Datadog.IncidentTimestampOverrideRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentTimestampOverrideDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTimestampOverrideDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsTimestampOverrides = "incidents_timestamp_overrides"
    }
}
