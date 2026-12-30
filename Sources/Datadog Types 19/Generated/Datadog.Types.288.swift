public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatsigAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatsigAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.StatsigAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.StatsigAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .statsigApiKey
        }

        private init(type: Datadog.StatsigAPIKeyUpdate.TypeValue, apiKey: Datadog.StatsigAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.StatsigAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatsigAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statsigApiKey = "StatsigAPIKey"
    }
}
