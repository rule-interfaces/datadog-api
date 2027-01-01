public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentPageRoleReference: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Datadog.IncidentPageRoleReference.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentPageRoleReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentPageRoleReference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incident_user_defined_roles": .incidentUserDefinedRoles
            case "incident_reserved_roles": .incidentReservedRoles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incidentUserDefinedRoles: "incident_user_defined_roles"
        case .incidentReservedRoles: "incident_reserved_roles"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentPageRoleReference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incidentUserDefinedRoles
        case incidentReservedRoles
        case other(String)
    }
}
