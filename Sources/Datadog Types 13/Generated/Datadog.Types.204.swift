public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientRelationshipUserAuthorizedClients: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData]
        public var links: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsLinks

        public init(data: [Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData], links: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsLinks) {
            self.data = data
            self.links = links
        }
    }
}
