public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_13
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPersonalAccessTokensResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AccessTokenListItem]?
        public var included: [Datadog.LeakedKey]?
        public var meta: Datadog.PersonalAccessTokenResponseMeta?

        public init(data: [Datadog.AccessTokenListItem]? = nil, included: [Datadog.LeakedKey]? = nil, meta: Datadog.PersonalAccessTokenResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
