public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_14
public import JSON

extension Datadog {
    public enum IncidentIntegrationMetadataMetadata: Hashable, Sendable, JSON.Coded {
        indirect case slackIntegrationMetadata(Datadog.SlackIntegrationMetadata)
        indirect case jiraIntegrationMetadata(Datadog.JiraIntegrationMetadata)
        indirect case msTeamsIntegrationMetadata(Datadog.MSTeamsIntegrationMetadata)
        case other(JSON)
    }
}

extension Datadog.IncidentIntegrationMetadataMetadata {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["channels"]) { return .slackIntegrationMetadata(try Datadog.SlackIntegrationMetadata.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["issues"]) { return .jiraIntegrationMetadata(try Datadog.JiraIntegrationMetadata.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["teams"]) { return .msTeamsIntegrationMetadata(try Datadog.MSTeamsIntegrationMetadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .slackIntegrationMetadata(let value): try Datadog.SlackIntegrationMetadata.coder.json(value)
                case .jiraIntegrationMetadata(let value): try Datadog.JiraIntegrationMetadata.coder.json(value)
                case .msTeamsIntegrationMetadata(let value): try Datadog.MSTeamsIntegrationMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
