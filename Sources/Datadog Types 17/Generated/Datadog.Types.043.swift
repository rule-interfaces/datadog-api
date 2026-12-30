public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRolePatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentUserDefinedRolePatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentUserDefinedRolePatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentUserDefinedRolePatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .incidentUserDefinedRoles
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentUserDefinedRolePatchDataRequest.TypeValue,
            attributes: Datadog.IncidentUserDefinedRolePatchDataAttributesRequest?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentUserDefinedRolePatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedRolePatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentUserDefinedRoles = "incident_user_defined_roles"
    }
}
