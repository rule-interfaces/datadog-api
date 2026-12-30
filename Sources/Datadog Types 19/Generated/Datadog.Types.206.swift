public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationships: Hashable, Sendable, JSON.Coded {
        public var oauth2Client: Datadog.UserAuthorizedClientRelationshipOAuth2Client
        public var scopes: Datadog.UserAuthorizedClientRelationshipScopes
        public var user: Datadog.UserAuthorizedClientRelationshipUser

        public init(oauth2Client: Datadog.UserAuthorizedClientRelationshipOAuth2Client, scopes: Datadog.UserAuthorizedClientRelationshipScopes, user: Datadog.UserAuthorizedClientRelationshipUser) {
            self.oauth2Client = oauth2Client
            self.scopes = scopes
            self.user = user
        }
    }
}
