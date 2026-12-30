public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsSearchResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.FlakyTestsPagination?

        public init(pagination: Datadog.FlakyTestsPagination? = nil) {
            self.pagination = pagination
        }
    }
}
