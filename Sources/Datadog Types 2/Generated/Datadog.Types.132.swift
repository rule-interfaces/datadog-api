public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountAPITokenAuthRequest: Hashable, Sendable, JSON.Coded {
        public var apiToken: String
        public let authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest.AuthType

        public init(apiToken: String) {
            self.apiToken = apiToken
            self.authType = .coreweaveApiToken
        }

        private init(apiToken: String, authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest.AuthType) {
            self.apiToken = apiToken
            self.authType = authType
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coreweaveApiToken = "coreweave_api_token"
    }
}
