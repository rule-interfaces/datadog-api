public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentAIPostmortemDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentAIPostmortemDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentAIPostmortemDataResponse.TypeValue

        public init(attributes: Datadog.IncidentAIPostmortemDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .getIncidentAiPostmortemResponse
        }

        private init(attributes: Datadog.IncidentAIPostmortemDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentAIPostmortemDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentAIPostmortemDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentAIPostmortemDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getIncidentAiPostmortemResponse = "get_incident_ai_postmortem_response"
    }
}
