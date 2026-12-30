public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatsigIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.StatsigAPIKey
        public let type: Datadog.StatsigIntegration.TypeValue

        public init(credentials: Datadog.StatsigAPIKey) {
            self.credentials = credentials
            self.type = .statsig
        }

        private init(credentials: Datadog.StatsigAPIKey, type: Datadog.StatsigIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.StatsigIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatsigIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statsig = "Statsig"
    }
}
