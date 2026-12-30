public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRulePatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentRulePatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentRulePatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentRulePatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .incidentRules
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentRulePatchDataRequest.TypeValue, attributes: Datadog.IncidentRulePatchDataAttributesRequest?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentRulePatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentRulePatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentRules = "incident_rules"
    }
}
