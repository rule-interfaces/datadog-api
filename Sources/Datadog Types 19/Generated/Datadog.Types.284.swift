public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatsigAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.StatsigAPIKeyApiKey
        public let type: Datadog.StatsigAPIKey.TypeValue

        public init(apiKey: Datadog.StatsigAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .statsigApiKey
        }

        private init(apiKey: Datadog.StatsigAPIKeyApiKey, type: Datadog.StatsigAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.StatsigAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatsigAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statsigApiKey = "StatsigAPIKey"
    }
}
