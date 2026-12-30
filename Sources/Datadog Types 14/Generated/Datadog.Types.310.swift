public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryStrategy: Hashable, Sendable, JSON.Coded {
        public let kind: Datadog.RetryStrategy.Kind
        public var linear: Datadog.RetryStrategyLinear

        public init(linear: Datadog.RetryStrategyLinear) {
            self.linear = linear
            self.kind = .retryStrategyLinear
        }

        private init(kind: Datadog.RetryStrategy.Kind, linear: Datadog.RetryStrategyLinear) {
            self.kind = kind
            self.linear = linear
        }
    }
}

extension Datadog.RetryStrategy.Kind {
    public var description: String { rawValue }
}

extension Datadog.RetryStrategy {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retryStrategyLinear = "RETRY_STRATEGY_LINEAR"
    }
}
