public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccessTokenCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FullServiceAccessToken?

        public init(data: Datadog.FullServiceAccessToken? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceAccessToken?
        public var included: [Datadog.LeakedKey]?

        public init(data: Datadog.ServiceAccessToken? = nil, included: [Datadog.LeakedKey]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
