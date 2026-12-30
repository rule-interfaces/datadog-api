public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientRelationships: Hashable, Sendable, JSON.Coded {
        public var oauth2Client: Datadog.OrgAuthorizedClientRelationshipOAuth2Client
        public var userAuthorizedClients: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClients

        public init(oauth2Client: Datadog.OrgAuthorizedClientRelationshipOAuth2Client, userAuthorizedClients: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClients) {
            self.oauth2Client = oauth2Client
            self.userAuthorizedClients = userAuthorizedClients
        }
    }
}
