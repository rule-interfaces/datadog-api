public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum ServiceDefinitionV2Dot1Contact: Hashable, Sendable, JSON.Coded {
        indirect case serviceDefinitionV2Dot1Email(Datadog.ServiceDefinitionV2Dot1Email)
        indirect case serviceDefinitionV2Dot1Slack(Datadog.ServiceDefinitionV2Dot1Slack)
        indirect case serviceDefinitionV2Dot1MsTeams(Datadog.ServiceDefinitionV2Dot1MSTeams)
        case other(JSON)
    }
}

extension Datadog.ServiceDefinitionV2Dot1Contact {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("email") { return .serviceDefinitionV2Dot1Email(try Datadog.ServiceDefinitionV2Dot1Email.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("slack") { return .serviceDefinitionV2Dot1Slack(try Datadog.ServiceDefinitionV2Dot1Slack.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("microsoft-teams") { return .serviceDefinitionV2Dot1MsTeams(try Datadog.ServiceDefinitionV2Dot1MSTeams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serviceDefinitionV2Dot1Email(let value): try Datadog.ServiceDefinitionV2Dot1Email.coder.json(value)
                case .serviceDefinitionV2Dot1Slack(let value): try Datadog.ServiceDefinitionV2Dot1Slack.coder.json(value)
                case .serviceDefinitionV2Dot1MsTeams(let value): try Datadog.ServiceDefinitionV2Dot1MSTeams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
