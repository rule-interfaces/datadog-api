public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickupAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ClickupAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.ClickupAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.ClickupAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .clickupApiKey
        }

        private init(type: Datadog.ClickupAPIKeyUpdate.TypeValue, apiToken: Datadog.ClickupAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.ClickupAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClickupAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickupApiKey = "ClickupAPIKey"
    }
}
