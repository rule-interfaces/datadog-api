public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate.AuthType
        public var apiToken: String?

        public init(apiToken: String? = nil) {
            self.apiToken = apiToken
            self.authType = .coreweaveApiToken
        }

        private init(authType: Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate.AuthType, apiToken: String?) {
            self.authType = authType
            self.apiToken = apiToken
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountAPITokenAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coreweaveApiToken = "coreweave_api_token"
    }
}
