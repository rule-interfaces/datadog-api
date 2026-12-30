public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LaunchDarklyAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.LaunchDarklyAPIKeyApiToken
        public let type: Datadog.LaunchDarklyAPIKey.TypeValue

        public init(apiToken: Datadog.LaunchDarklyAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .launchDarklyApiKey
        }

        private init(apiToken: Datadog.LaunchDarklyAPIKeyApiToken, type: Datadog.LaunchDarklyAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.LaunchDarklyAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LaunchDarklyAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case launchDarklyApiKey = "LaunchDarklyAPIKey"
    }
}
