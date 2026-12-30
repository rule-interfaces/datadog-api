public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchAttributes: Hashable, Sendable, JSON.Coded {
        public var results: [Datadog.OutcomesBatchRequestItem]?

        public init(results: [Datadog.OutcomesBatchRequestItem]? = nil) {
            self.results = results
        }
    }
}
