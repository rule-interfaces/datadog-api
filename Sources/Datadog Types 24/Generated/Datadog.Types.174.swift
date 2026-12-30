public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum UserResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case organization(Datadog.Organization)
        indirect case permission(Datadog.Permission)
        indirect case role(Datadog.Role)
        case other(JSON)
    }
}

extension Datadog.UserResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("orgs") { return .organization(try Datadog.Organization.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("permissions") { return .permission(try Datadog.Permission.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("roles") { return .role(try Datadog.Role.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try Datadog.Organization.coder.json(value)
                case .permission(let value): try Datadog.Permission.coder.json(value)
                case .role(let value): try Datadog.Role.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
