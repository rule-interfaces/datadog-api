public import Datadog_Types_1
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum GithubCredentialsUpdate: Hashable, Sendable, JSON.Coded {
        indirect case githubAppUpdate(Datadog.GithubAppUpdate)
        indirect case githubPersonalAccessTokenUpdate(Datadog.GithubPersonalAccessTokenUpdate)
        case other(JSON)
    }
}

extension Datadog.GithubCredentialsUpdate {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("GithubApp") { return .githubAppUpdate(try Datadog.GithubAppUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GithubPersonalAccessToken") {
                    return .githubPersonalAccessTokenUpdate(try Datadog.GithubPersonalAccessTokenUpdate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .githubAppUpdate(let value): try Datadog.GithubAppUpdate.coder.json(value)
                case .githubPersonalAccessTokenUpdate(let value): try Datadog.GithubPersonalAccessTokenUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
