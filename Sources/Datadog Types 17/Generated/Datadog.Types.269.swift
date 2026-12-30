public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayerRelationships: Hashable, Sendable, JSON.Coded {
        public var members: Datadog.LayerRelationshipsMembers?

        public init(members: Datadog.LayerRelationshipsMembers? = nil) {
            self.members = members
        }
    }
}
