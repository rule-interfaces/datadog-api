public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum IncidentUserDefinedRoleIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case incidentUserData(Datadog.IncidentUserData)
        indirect case incidentTypeObject(Datadog.IncidentTypeObject)
        case other(JSON)
    }
}

extension Datadog.IncidentUserDefinedRoleIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("incident_types") { return .incidentTypeObject(try Datadog.IncidentTypeObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .incidentUserData(try Datadog.IncidentUserData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .incidentUserData(let value): try Datadog.IncidentUserData.coder.json(value)
                case .incidentTypeObject(let value): try Datadog.IncidentTypeObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
