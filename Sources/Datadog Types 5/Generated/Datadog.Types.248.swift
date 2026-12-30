public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClickhouseDestinationAuth: Hashable, Sendable, JSON.Coded {
        public let strategy: Datadog.ObservabilityPipelineClickhouseDestinationAuth.Strategy
        public var passwordKey: String?
        public var usernameKey: String?

        public init(passwordKey: String? = nil, usernameKey: String? = nil) {
            self.passwordKey = passwordKey
            self.usernameKey = usernameKey
            self.strategy = .basic
        }

        private init(strategy: Datadog.ObservabilityPipelineClickhouseDestinationAuth.Strategy, passwordKey: String?, usernameKey: String?) {
            self.strategy = strategy
            self.passwordKey = passwordKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationAuth.Strategy {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationAuth {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
