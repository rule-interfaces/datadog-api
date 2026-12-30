public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyResourcesMetadata: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.MonthlyResourcesPagination?

        public init(pagination: Datadog.MonthlyResourcesPagination? = nil) {
            self.pagination = pagination
        }
    }
}
