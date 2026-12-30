public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum GithubPersonalAccessTokenUpdateAccessToken: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case actionConnectionAwsSecretsManagerReference(Datadog.ActionConnectionAWSSecretsManagerReference)
        case other(JSON)
    }
}

extension Datadog.GithubPersonalAccessTokenUpdateAccessToken {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("aws_secrets_manager") {
                    return .actionConnectionAwsSecretsManagerReference(try Datadog.ActionConnectionAWSSecretsManagerReference.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .actionConnectionAwsSecretsManagerReference(let value): try Datadog.ActionConnectionAWSSecretsManagerReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
