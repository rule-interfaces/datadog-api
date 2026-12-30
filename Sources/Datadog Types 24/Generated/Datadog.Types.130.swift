public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedServiceAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdatedServiceAccessToken

        public init(data: Datadog.UpdatedServiceAccessToken) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialApplicationKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PartialApplicationKey?
        public var included: [Datadog.ApplicationKeyResponseIncludedItem]?

        public init(data: Datadog.PartialApplicationKey? = nil, included: [Datadog.ApplicationKeyResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
