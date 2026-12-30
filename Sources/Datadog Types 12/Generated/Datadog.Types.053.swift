public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAPIsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.ListAPIsResponseMetaPagination?

        public init(pagination: Datadog.ListAPIsResponseMetaPagination? = nil) {
            self.pagination = pagination
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppsResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ListAppsResponseMetaPage?

        public init(page: Datadog.ListAppsResponseMetaPage? = nil) {
            self.page = page
        }
    }
}
