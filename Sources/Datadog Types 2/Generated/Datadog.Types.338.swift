public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountOAuthAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountOAuthAuthResponse.AuthType
        public var clientId: String
        public var azureTenantId: String?

        public init(clientId: String, azureTenantId: String? = nil) {
            self.clientId = clientId
            self.azureTenantId = azureTenantId
            self.authType = .databricksOauth
        }

        private init(authType: Datadog.DatabricksIntegrationAccountOAuthAuthResponse.AuthType, clientId: String, azureTenantId: String?) {
            self.authType = authType
            self.clientId = clientId
            self.azureTenantId = azureTenantId
        }
    }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case databricksOauth = "databricks_oauth"
    }
}
