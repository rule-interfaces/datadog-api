public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DatabricksIntegrationAccountAuthenticationUpdate: Hashable, Sendable, JSON.Coded {
        indirect case databricksIntegrationAccountOAuthAuthUpdate(Datadog.DatabricksIntegrationAccountOAuthAuthUpdate)
        indirect case databricksIntegrationAccountPrivateActionRunnerAuthUpdate(Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate)
        indirect case databricksIntegrationAccountBearerTokenAuthUpdate(Datadog.DatabricksIntegrationAccountBearerTokenAuthUpdate)
        case other(JSON)
    }
}

extension Datadog.DatabricksIntegrationAccountAuthenticationUpdate {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("databricks_oauth") {
                    return .databricksIntegrationAccountOAuthAuthUpdate(try Datadog.DatabricksIntegrationAccountOAuthAuthUpdate.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("private_action_runner") {
                    return .databricksIntegrationAccountPrivateActionRunnerAuthUpdate(try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("bearer_token") {
                    return .databricksIntegrationAccountBearerTokenAuthUpdate(try Datadog.DatabricksIntegrationAccountBearerTokenAuthUpdate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .databricksIntegrationAccountOAuthAuthUpdate(let value): try Datadog.DatabricksIntegrationAccountOAuthAuthUpdate.coder.json(value)
                case .databricksIntegrationAccountPrivateActionRunnerAuthUpdate(let value): try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate.coder.json(value)
                case .databricksIntegrationAccountBearerTokenAuthUpdate(let value): try Datadog.DatabricksIntegrationAccountBearerTokenAuthUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
