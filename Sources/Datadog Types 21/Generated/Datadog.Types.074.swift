public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthScopesRestrictionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OAuthScopesRestrictionResponseData

        public init(data: Datadog.OAuthScopesRestrictionResponseData) {
            self.data = data
        }
    }
}
