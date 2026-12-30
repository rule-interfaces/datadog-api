public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyDataRelationshipsCreatedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPageEmailAccessPolicyDataRelationshipsCreatedByUserData

        public init(data: Datadog.StatusPageEmailAccessPolicyDataRelationshipsCreatedByUserData) {
            self.data = data
        }
    }
}
