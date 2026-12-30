public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentStatusPatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentStatusPatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentStatusPatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentStatusPatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .incidentStatuses
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentStatusPatchDataRequest.TypeValue, attributes: Datadog.IncidentStatusPatchDataAttributesRequest?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentStatusPatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentStatusPatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentStatuses = "incident_statuses"
    }
}
