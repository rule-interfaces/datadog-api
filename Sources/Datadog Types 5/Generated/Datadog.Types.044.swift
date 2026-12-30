public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountServiceAccountAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest.AuthType
        public var serviceAccountId: String
        public var privateKey: String?
        public var publicKeyId: String?
        public var staticApiKey: String?

        public init(serviceAccountId: String, privateKey: String? = nil, publicKeyId: String? = nil, staticApiKey: String? = nil) {
            self.serviceAccountId = serviceAccountId
            self.privateKey = privateKey
            self.publicKeyId = publicKeyId
            self.staticApiKey = staticApiKey
            self.authType = .nebiusServiceAccount
        }

        private init(authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest.AuthType, serviceAccountId: String, privateKey: String?, publicKeyId: String?, staticApiKey: String?) {
            self.authType = authType
            self.serviceAccountId = serviceAccountId
            self.privateKey = privateKey
            self.publicKeyId = publicKeyId
            self.staticApiKey = staticApiKey
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nebiusServiceAccount = "nebius_service_account"
    }
}
