public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IdentityProviderAttributes
        public var id: String
        public let type: Datadog.IdentityProviderData.TypeValue

        public init(attributes: Datadog.IdentityProviderAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .identityProviders
        }

        private init(attributes: Datadog.IdentityProviderAttributes, id: String, type: Datadog.IdentityProviderData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IdentityProviderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IdentityProviderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identityProviders = "identity_providers"
    }
}
