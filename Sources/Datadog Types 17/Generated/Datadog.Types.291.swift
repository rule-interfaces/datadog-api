public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LaunchDarklyAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.LaunchDarklyAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.LaunchDarklyAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.LaunchDarklyAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .launchDarklyApiKey
        }

        private init(type: Datadog.LaunchDarklyAPIKeyUpdate.TypeValue, apiToken: Datadog.LaunchDarklyAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.LaunchDarklyAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LaunchDarklyAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case launchDarklyApiKey = "LaunchDarklyAPIKey"
    }
}
