public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_20
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FullPersonalAccessToken?

        public init(data: Datadog.FullPersonalAccessToken? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PersonalAccessToken?
        public var included: [Datadog.LeakedKey]?

        public init(data: Datadog.PersonalAccessToken? = nil, included: [Datadog.LeakedKey]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
