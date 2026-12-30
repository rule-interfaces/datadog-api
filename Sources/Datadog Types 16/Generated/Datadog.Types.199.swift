public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.NullableUserRelationship?
        public var modifiedBy: Datadog.NullableUserRelationship?

        public init(createdBy: Datadog.NullableUserRelationship? = nil, modifiedBy: Datadog.NullableUserRelationship? = nil) {
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
        }
    }
}
