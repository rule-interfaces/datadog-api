public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountServiceAccountAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse.AuthType
        public var serviceAccountId: String
        public var publicKeyId: String?

        public init(serviceAccountId: String, publicKeyId: String? = nil) {
            self.serviceAccountId = serviceAccountId
            self.publicKeyId = publicKeyId
            self.authType = .nebiusServiceAccount
        }

        private init(authType: Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse.AuthType, serviceAccountId: String, publicKeyId: String?) {
            self.authType = authType
            self.serviceAccountId = serviceAccountId
            self.publicKeyId = publicKeyId
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountServiceAccountAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nebiusServiceAccount = "nebius_service_account"
    }
}
