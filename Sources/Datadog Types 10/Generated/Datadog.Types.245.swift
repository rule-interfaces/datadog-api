public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DatabricksIntegrationAccountAuthenticationResponse: Hashable, Sendable, JSON.Coded {
        indirect case databricksIntegrationAccountOAuthAuthResponse(Datadog.DatabricksIntegrationAccountOAuthAuthResponse)
        indirect case databricksIntegrationAccountPrivateActionRunnerAuthResponse(Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse)
        indirect case databricksIntegrationAccountBearerTokenAuthResponse(Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse)
        case other(JSON)
    }
}

extension Datadog.DatabricksIntegrationAccountAuthenticationResponse {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("private_action_runner") {
                    return .databricksIntegrationAccountPrivateActionRunnerAuthResponse(try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("databricks_oauth") {
                    return .databricksIntegrationAccountOAuthAuthResponse(try Datadog.DatabricksIntegrationAccountOAuthAuthResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("bearer_token") {
                    return .databricksIntegrationAccountBearerTokenAuthResponse(try Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .databricksIntegrationAccountOAuthAuthResponse(let value): try Datadog.DatabricksIntegrationAccountOAuthAuthResponse.coder.json(value)
                case .databricksIntegrationAccountPrivateActionRunnerAuthResponse(let value): try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse.coder.json(value)
                case .databricksIntegrationAccountBearerTokenAuthResponse(let value): try Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
