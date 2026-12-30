public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.TeamsResponseMetaPagination?

        public init(pagination: Datadog.TeamsResponseMetaPagination? = nil) {
            self.pagination = pagination
        }
    }
}
