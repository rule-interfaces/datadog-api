public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateComponentRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var group: Datadog.CreateComponentRequestDataRelationshipsGroup?

        public init(group: Datadog.CreateComponentRequestDataRelationshipsGroup? = nil) {
            self.group = group
        }
    }
}
