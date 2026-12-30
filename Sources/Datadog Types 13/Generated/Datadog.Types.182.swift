public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationToEntity: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipItem?
        public var meta: Datadog.EntityMeta?

        public init(data: Datadog.RelationshipItem? = nil, meta: Datadog.EntityMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
