public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityAttributes?
        public var id: String?
        public var meta: Datadog.EntityMeta?
        public var relationships: Datadog.EntityRelationships?
        public var type: String?

        public init(attributes: Datadog.EntityAttributes? = nil, id: String? = nil, meta: Datadog.EntityMeta? = nil, relationships: Datadog.EntityRelationships? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.relationships = relationships
            self.type = type
        }
    }
}
