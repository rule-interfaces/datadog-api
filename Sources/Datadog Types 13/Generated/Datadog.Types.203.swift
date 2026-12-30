public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientRelationshipOAuth2Client: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgAuthorizedClientRelationshipOAuth2ClientData

        public init(data: Datadog.OrgAuthorizedClientRelationshipOAuth2ClientData) {
            self.data = data
        }
    }
}
