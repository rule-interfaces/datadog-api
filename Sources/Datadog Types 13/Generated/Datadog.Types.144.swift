public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyRelationshipToOne: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupPolicyRelationshipToOneData

        public init(data: Datadog.OrgGroupPolicyRelationshipToOneData) {
            self.data = data
        }
    }
}
