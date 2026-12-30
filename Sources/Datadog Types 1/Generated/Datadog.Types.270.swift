public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureTenant: Hashable, Sendable, JSON.Coded {
        public var appClientId: String
        public var clientSecret: String
        public var tenantId: String
        public let type: Datadog.AzureTenant.TypeValue
        public var customScopes: String?

        public init(appClientId: String, clientSecret: String, tenantId: String, customScopes: String? = nil) {
            self.appClientId = appClientId
            self.clientSecret = clientSecret
            self.tenantId = tenantId
            self.customScopes = customScopes
            self.type = .azureTenant
        }

        private init(appClientId: String, clientSecret: String, tenantId: String, type: Datadog.AzureTenant.TypeValue, customScopes: String?) {
            self.appClientId = appClientId
            self.clientSecret = clientSecret
            self.tenantId = tenantId
            self.type = type
            self.customScopes = customScopes
        }
    }
}

extension Datadog.AzureTenant.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureTenant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureTenant = "AzureTenant"
    }
}
