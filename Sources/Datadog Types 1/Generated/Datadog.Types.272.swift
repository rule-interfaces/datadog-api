public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureTenantUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AzureTenantUpdate.TypeValue
        public var appClientId: String?
        public var clientSecret: String?
        public var customScopes: String?
        public var tenantId: String?

        public init(appClientId: String? = nil, clientSecret: String? = nil, customScopes: String? = nil, tenantId: String? = nil) {
            self.appClientId = appClientId
            self.clientSecret = clientSecret
            self.customScopes = customScopes
            self.tenantId = tenantId
            self.type = .azureTenant
        }

        private init(type: Datadog.AzureTenantUpdate.TypeValue, appClientId: String?, clientSecret: String?, customScopes: String?, tenantId: String?) {
            self.type = type
            self.appClientId = appClientId
            self.clientSecret = clientSecret
            self.customScopes = customScopes
            self.tenantId = tenantId
        }
    }
}

extension Datadog.AzureTenantUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureTenantUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureTenant = "AzureTenant"
    }
}
