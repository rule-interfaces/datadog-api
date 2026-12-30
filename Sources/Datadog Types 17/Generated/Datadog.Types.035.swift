public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HamrOrgConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.HamrOrgConnectionDataResponse

        public init(data: Datadog.HamrOrgConnectionDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IdentityProviderData]

        public init(data: [Datadog.IdentityProviderData]) {
            self.data = data
        }
    }
}
