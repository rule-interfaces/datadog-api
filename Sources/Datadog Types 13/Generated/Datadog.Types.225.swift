public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToRuleData: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToRuleDataObject?

        public init(data: Datadog.RelationshipToRuleDataObject? = nil) {
            self.data = data
        }
    }
}
