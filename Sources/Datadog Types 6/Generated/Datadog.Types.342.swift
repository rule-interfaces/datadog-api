import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryStrategyLinear: Hashable, Sendable, JSON.Coded {
        public var interval: String
        @Named("maxRetries")
        public var maxRetries: Int32

        public init(interval: String, maxRetries: Int32) {
            self.interval = interval
            self.maxRetries = maxRetries
        }
    }
}
