import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorHandler: Hashable, Sendable, JSON.Coded {
        @Named("fallbackStepName")
        public var fallbackStepName: String
        @Named("retryStrategy")
        public var retryStrategy: Datadog.RetryStrategy

        public init(fallbackStepName: String, retryStrategy: Datadog.RetryStrategy) {
            self.fallbackStepName = fallbackStepName
            self.retryStrategy = retryStrategy
        }
    }
}
