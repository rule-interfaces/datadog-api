public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOverrideIdentityProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserOverrideIdentityProviderData]

        public init(data: [Datadog.UserOverrideIdentityProviderData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ValidateV2Data

        public init(data: Datadog.ValidateV2Data) {
            self.data = data
        }
    }
}
