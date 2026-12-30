public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum APIKeyResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case leakedKey(Datadog.LeakedKey)
        indirect case apiKeyIncludedHost(Datadog.APIKeyIncludedHost)
        case other(JSON)
    }
}

extension Datadog.APIKeyResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("leaked_keys") { return .leakedKey(try Datadog.LeakedKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hosts") { return .apiKeyIncludedHost(try Datadog.APIKeyIncludedHost.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .leakedKey(let value): try Datadog.LeakedKey.coder.json(value)
                case .apiKeyIncludedHost(let value): try Datadog.APIKeyIncludedHost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
