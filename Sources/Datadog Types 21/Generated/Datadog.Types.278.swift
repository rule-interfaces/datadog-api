public import Datadog_Types_1
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum GithubCredentials: Hashable, Sendable, JSON.Coded {
        indirect case githubApp(Datadog.GithubApp)
        indirect case githubPersonalAccessToken(Datadog.GithubPersonalAccessToken)
        case other(JSON)
    }
}

extension Datadog.GithubCredentials {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("GithubApp") { return .githubApp(try Datadog.GithubApp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GithubPersonalAccessToken") { return .githubPersonalAccessToken(try Datadog.GithubPersonalAccessToken.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .githubApp(let value): try Datadog.GithubApp.coder.json(value)
                case .githubPersonalAccessToken(let value): try Datadog.GithubPersonalAccessToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
