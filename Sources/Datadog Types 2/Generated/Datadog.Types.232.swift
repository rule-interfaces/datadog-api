public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountOAuthAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountOAuthAuthUpdate.AuthType
        public var azureTenantId: String?
        public var clientId: String?
        public var clientSecret: String?

        public init(azureTenantId: String? = nil, clientId: String? = nil, clientSecret: String? = nil) {
            self.azureTenantId = azureTenantId
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.authType = .databricksOauth
        }

        private init(authType: Datadog.DatabricksIntegrationAccountOAuthAuthUpdate.AuthType, azureTenantId: String?, clientId: String?, clientSecret: String?) {
            self.authType = authType
            self.azureTenantId = azureTenantId
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountOAuthAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case databricksOauth = "databricks_oauth"
    }
}
