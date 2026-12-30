public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum ServiceDefinitionV2Contact: Hashable, Sendable, JSON.Coded {
        indirect case serviceDefinitionV2Email(Datadog.ServiceDefinitionV2Email)
        indirect case serviceDefinitionV2Slack(Datadog.ServiceDefinitionV2Slack)
        indirect case serviceDefinitionV2MsTeams(Datadog.ServiceDefinitionV2MSTeams)
        case other(JSON)
    }
}

extension Datadog.ServiceDefinitionV2Contact {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("email") { return .serviceDefinitionV2Email(try Datadog.ServiceDefinitionV2Email.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("slack") { return .serviceDefinitionV2Slack(try Datadog.ServiceDefinitionV2Slack.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("microsoft-teams") { return .serviceDefinitionV2MsTeams(try Datadog.ServiceDefinitionV2MSTeams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serviceDefinitionV2Email(let value): try Datadog.ServiceDefinitionV2Email.coder.json(value)
                case .serviceDefinitionV2Slack(let value): try Datadog.ServiceDefinitionV2Slack.coder.json(value)
                case .serviceDefinitionV2MsTeams(let value): try Datadog.ServiceDefinitionV2MSTeams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
