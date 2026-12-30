public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountOAuthAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountOAuthAuthRequest.AuthType
        public var clientId: String
        public var clientSecret: String
        public var azureTenantId: String?

        public init(clientId: String, clientSecret: String, azureTenantId: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.azureTenantId = azureTenantId
            self.authType = .databricksOauth
        }

        private init(authType: Datadog.DatabricksIntegrationAccountOAuthAuthRequest.AuthType, clientId: String, clientSecret: String, azureTenantId: String?) {
            self.authType = authType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.azureTenantId = azureTenantId
        }
    }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case databricksOauth = "databricks_oauth"
    }
}
