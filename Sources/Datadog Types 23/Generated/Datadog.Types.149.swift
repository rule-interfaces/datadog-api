public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServiceAccessTokensResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceAccessToken]?
        public var included: [Datadog.LeakedKey]?
        public var meta: Datadog.ServiceAccessTokenResponseMeta?

        public init(data: [Datadog.ServiceAccessToken]? = nil, included: [Datadog.LeakedKey]? = nil, meta: Datadog.ServiceAccessTokenResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
