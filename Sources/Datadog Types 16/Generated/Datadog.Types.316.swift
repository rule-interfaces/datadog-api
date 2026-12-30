import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionGate: Hashable, Sendable, JSON.Coded {
        @Named("completionCondition")
        public var completionCondition: Datadog.CompletionCondition
        @Named("retryStrategy")
        public var retryStrategy: Datadog.RetryStrategy

        public init(completionCondition: Datadog.CompletionCondition, retryStrategy: Datadog.RetryStrategy) {
            self.completionCondition = completionCondition
            self.retryStrategy = retryStrategy
        }
    }
}
