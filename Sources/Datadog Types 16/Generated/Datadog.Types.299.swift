public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickupAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.ClickupAPIKeyApiToken
        public let type: Datadog.ClickupAPIKey.TypeValue

        public init(apiToken: Datadog.ClickupAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .clickupApiKey
        }

        private init(apiToken: Datadog.ClickupAPIKeyApiToken, type: Datadog.ClickupAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.ClickupAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClickupAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickupApiKey = "ClickupAPIKey"
    }
}
