public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.StatusPageEmailAccessPolicyDataRelationshipsCreatedByUser
        public var statusPage: Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPage

        public init(createdByUser: Datadog.StatusPageEmailAccessPolicyDataRelationshipsCreatedByUser, statusPage: Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPage) {
            self.createdByUser = createdByUser
            self.statusPage = statusPage
        }
    }
}
