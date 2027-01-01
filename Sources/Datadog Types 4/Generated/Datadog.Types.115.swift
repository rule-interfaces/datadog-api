public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderAttributes: Hashable, Sendable, JSON.Coded {
        public var authenticationMethod: String
        public var enabled: Bool

        public init(authenticationMethod: String, enabled: Bool) {
            self.authenticationMethod = authenticationMethod
            self.enabled = enabled
        }
    }
}
