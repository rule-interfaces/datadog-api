public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct OAuthScopesRestrictionResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var requiredPermissionScopes: [String]?
        public var scopesRestriction: Datadog.OAuthScopesRestriction?

        public init(requiredPermissionScopes: [String]? = nil, scopesRestriction: Datadog.OAuthScopesRestriction? = nil) {
            self.requiredPermissionScopes = requiredPermissionScopes
            self.scopesRestriction = scopesRestriction
        }
    }
}
