public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IdentityProviderUpdateAttributes
        public var id: String
        public let type: Datadog.IdentityProviderUpdateData.TypeValue

        public init(attributes: Datadog.IdentityProviderUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .identityProviders
        }

        private init(attributes: Datadog.IdentityProviderUpdateAttributes, id: String, type: Datadog.IdentityProviderUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IdentityProviderUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IdentityProviderUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identityProviders = "identity_providers"
    }
}
