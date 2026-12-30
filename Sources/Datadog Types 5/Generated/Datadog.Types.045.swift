public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountServiceAccountAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate.AuthType
        public var privateKey: String?
        public var publicKeyId: String?
        public var serviceAccountId: String?
        public var staticApiKey: String?

        public init(privateKey: String? = nil, publicKeyId: String? = nil, serviceAccountId: String? = nil, staticApiKey: String? = nil) {
            self.privateKey = privateKey
            self.publicKeyId = publicKeyId
            self.serviceAccountId = serviceAccountId
            self.staticApiKey = staticApiKey
            self.authType = .nebiusServiceAccount
        }

        private init(authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate.AuthType, privateKey: String?, publicKeyId: String?, serviceAccountId: String?, staticApiKey: String?) {
            self.authType = authType
            self.privateKey = privateKey
            self.publicKeyId = publicKeyId
            self.serviceAccountId = serviceAccountId
            self.staticApiKey = staticApiKey
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nebiusServiceAccount = "nebius_service_account"
    }
}
