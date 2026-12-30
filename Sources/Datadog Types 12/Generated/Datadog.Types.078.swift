public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRespondersResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.IncidentRespondersResponseMetaPage?
        public var pagination: Datadog.IncidentRespondersPagination?

        public init(page: Datadog.IncidentRespondersResponseMetaPage? = nil, pagination: Datadog.IncidentRespondersPagination? = nil) {
            self.page = page
            self.pagination = pagination
        }
    }
}
