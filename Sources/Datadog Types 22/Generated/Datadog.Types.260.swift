public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatsigIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatsigIntegrationUpdate.TypeValue
        public var credentials: Datadog.StatsigAPIKeyUpdate?

        public init(credentials: Datadog.StatsigAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .statsig
        }

        private init(type: Datadog.StatsigIntegrationUpdate.TypeValue, credentials: Datadog.StatsigAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.StatsigIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatsigIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statsig = "Statsig"
    }
}
