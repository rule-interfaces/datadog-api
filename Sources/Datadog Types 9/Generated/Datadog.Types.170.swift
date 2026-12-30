public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum AWSAuthConfig: Hashable, Sendable, JSON.Coded {
        indirect case awsAuthConfigKeys(Datadog.AWSAuthConfigKeys)
        indirect case awsAuthConfigRole(Datadog.AWSAuthConfigRole)
        case other(JSON)
    }
}

extension Datadog.AWSAuthConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["access_key_id"]) { return .awsAuthConfigKeys(try Datadog.AWSAuthConfigKeys.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["role_name"]) { return .awsAuthConfigRole(try Datadog.AWSAuthConfigRole.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsAuthConfigKeys(let value): try Datadog.AWSAuthConfigKeys.coder.json(value)
                case .awsAuthConfigRole(let value): try Datadog.AWSAuthConfigRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
