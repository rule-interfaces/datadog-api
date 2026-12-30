public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineElasticsearchDestinationAuth: Hashable, Sendable, JSON.Coded {
        public var strategy: Datadog.ObservabilityPipelineElasticsearchDestinationAuth.Strategy
        public var passwordKey: String?
        public var usernameKey: String?

        public init(strategy: Datadog.ObservabilityPipelineElasticsearchDestinationAuth.Strategy, passwordKey: String? = nil, usernameKey: String? = nil) {
            self.strategy = strategy
            self.passwordKey = passwordKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestinationAuth.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "aws": .aws
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .aws: "aws"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineElasticsearchDestinationAuth {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case aws
        case other(String)
    }
}
