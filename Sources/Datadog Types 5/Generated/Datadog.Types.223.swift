public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientRelationshipUserAuthorizedClientsLinks: Hashable, Sendable, JSON.Coded {
        public var related: String

        public init(related: String) {
            self.related = related
        }
    }
}
