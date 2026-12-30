public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.IncidentResponseMetaPagination?

        public init(pagination: Datadog.IncidentResponseMetaPagination? = nil) {
            self.pagination = pagination
        }
    }
}
