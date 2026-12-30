public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.PersonalAccessTokenResponseMetaPage?

        public init(page: Datadog.PersonalAccessTokenResponseMetaPage? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpacksResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.PowerpacksResponseMetaPagination?

        public init(pagination: Datadog.PowerpacksResponseMetaPagination? = nil) {
            self.pagination = pagination
        }
    }
}
