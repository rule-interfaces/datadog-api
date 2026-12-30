public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum IncidentResponderIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case incidentUserData(Datadog.IncidentUserData)
        indirect case incidentRoleAssignmentDataResponse(Datadog.IncidentRoleAssignmentDataResponse)
        case other(JSON)
    }
}

extension Datadog.IncidentResponderIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("incident_role_assignments") {
                    return .incidentRoleAssignmentDataResponse(try Datadog.IncidentRoleAssignmentDataResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("users") { return .incidentUserData(try Datadog.IncidentUserData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .incidentUserData(let value): try Datadog.IncidentUserData.coder.json(value)
                case .incidentRoleAssignmentDataResponse(let value): try Datadog.IncidentRoleAssignmentDataResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
