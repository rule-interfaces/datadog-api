public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFlakyTestsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var hasErrors: Bool
        public var results: [Datadog.UpdateFlakyTestsResponseResult]

        public init(hasErrors: Bool, results: [Datadog.UpdateFlakyTestsResponseResult]) {
            self.hasErrors = hasErrors
            self.results = results
        }
    }
}
