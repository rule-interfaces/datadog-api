public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOAuthScopesRestrictionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var oidcScopes: [Datadog.UpsertOAuthScopesRestrictionDataAttributes.OidcScopes]?
        public var permissionScopes: [String]?

        public init(oidcScopes: [Datadog.UpsertOAuthScopesRestrictionDataAttributes.OidcScopes]? = nil, permissionScopes: [String]? = nil) {
            self.oidcScopes = oidcScopes
            self.permissionScopes = permissionScopes
        }
    }
}

extension Datadog.UpsertOAuthScopesRestrictionDataAttributes.OidcScopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openid": .openid
            case "profile": .profile
            case "email": .email
            case "offline_access": .offlineAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openid: "openid"
        case .profile: "profile"
        case .email: "email"
        case .offlineAccess: "offline_access"
        case .other(let value): value
        }
    }
}

extension Datadog.UpsertOAuthScopesRestrictionDataAttributes {
    public enum OidcScopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openid
        case profile
        case email
        case offlineAccess
        case other(String)
    }
}
