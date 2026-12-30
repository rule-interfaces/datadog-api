public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToSAMLAssertionAttribute: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToSAMLAssertionAttributeData

        public init(data: Datadog.RelationshipToSAMLAssertionAttributeData) {
            self.data = data
        }
    }
}
