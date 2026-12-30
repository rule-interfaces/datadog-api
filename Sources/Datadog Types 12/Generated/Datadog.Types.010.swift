public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimestampOverrideDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTimestampOverrideDataAttributesRequest
        public let type: Datadog.IncidentTimestampOverrideDataRequest.TypeValue

        public init(attributes: Datadog.IncidentTimestampOverrideDataAttributesRequest) {
            self.attributes = attributes
            self.type = .incidentsTimestampOverrides
        }

        private init(attributes: Datadog.IncidentTimestampOverrideDataAttributesRequest, type: Datadog.IncidentTimestampOverrideDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentTimestampOverrideDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTimestampOverrideDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsTimestampOverrides = "incidents_timestamp_overrides"
    }
}
