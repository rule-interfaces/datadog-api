public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOverrideIdentityProviderData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UserOverrideIdentityProviderAttributes
        public var id: String
        public let type: Datadog.UserOverrideIdentityProviderData.TypeValue

        public init(attributes: Datadog.UserOverrideIdentityProviderAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .identityProviders
        }

        private init(attributes: Datadog.UserOverrideIdentityProviderAttributes, id: String, type: Datadog.UserOverrideIdentityProviderData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UserOverrideIdentityProviderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserOverrideIdentityProviderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identityProviders = "identity_providers"
    }
}
