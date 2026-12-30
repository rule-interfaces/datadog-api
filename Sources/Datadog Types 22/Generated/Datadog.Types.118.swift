public import Datadog_Types_1
public import Datadog_Types_12
public import JSON

extension Datadog {
    public enum ApplicationKeyResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case role(Datadog.Role)
        indirect case leakedKey(Datadog.LeakedKey)
        case other(JSON)
    }
}

extension Datadog.ApplicationKeyResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("leaked_keys") { return .leakedKey(try Datadog.LeakedKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("roles") { return .role(try Datadog.Role.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .role(let value): try Datadog.Role.coder.json(value)
                case .leakedKey(let value): try Datadog.LeakedKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
