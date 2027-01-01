public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DatabricksIntegrationAccountAuthenticationRequest: Hashable, Sendable, JSON.Coded {
        indirect case databricksIntegrationAccountOAuthAuthRequest(Datadog.DatabricksIntegrationAccountOAuthAuthRequest)
        indirect case databricksIntegrationAccountPrivateActionRunnerAuthRequest(Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthRequest)
        case other(JSON)
    }
}

extension Datadog.DatabricksIntegrationAccountAuthenticationRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("databricks_oauth") {
                    return .databricksIntegrationAccountOAuthAuthRequest(try Datadog.DatabricksIntegrationAccountOAuthAuthRequest.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("private_action_runner") {
                    return .databricksIntegrationAccountPrivateActionRunnerAuthRequest(try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .databricksIntegrationAccountOAuthAuthRequest(let value): try Datadog.DatabricksIntegrationAccountOAuthAuthRequest.coder.json(value)
                case .databricksIntegrationAccountPrivateActionRunnerAuthRequest(let value): try Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
