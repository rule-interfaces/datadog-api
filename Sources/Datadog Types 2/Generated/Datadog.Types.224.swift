public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountAPITokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthResponse.AuthType

        public init() {
            self.authType = .coreweaveApiToken
        }

        private init(authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coreweaveApiToken = "coreweave_api_token"
    }
}
