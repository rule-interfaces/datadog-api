public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentServiceNowRecordDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentServiceNowRecordDataAttributesRequest
        public let type: Datadog.IncidentServiceNowRecordDataRequest.TypeValue

        public init(attributes: Datadog.IncidentServiceNowRecordDataAttributesRequest) {
            self.attributes = attributes
            self.type = .incidentServicenowRecordPrompt
        }

        private init(attributes: Datadog.IncidentServiceNowRecordDataAttributesRequest, type: Datadog.IncidentServiceNowRecordDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentServiceNowRecordDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentServiceNowRecordDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentServicenowRecordPrompt = "incident_servicenow_record_prompt"
    }
}
