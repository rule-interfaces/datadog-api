public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentRuleDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentRuleDataResponse.TypeValue

        public init(attributes: Datadog.IncidentRuleDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .incidentsRules
        }

        private init(attributes: Datadog.IncidentRuleDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsRules = "incidents_rules"
    }
}
