public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimestampOverridePatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentTimestampOverridePatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentTimestampOverridePatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentTimestampOverridePatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .incidentsTimestampOverrides
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentTimestampOverridePatchDataRequest.TypeValue,
            attributes: Datadog.IncidentTimestampOverridePatchDataAttributesRequest?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentTimestampOverridePatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTimestampOverridePatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsTimestampOverrides = "incidents_timestamp_overrides"
    }
}
