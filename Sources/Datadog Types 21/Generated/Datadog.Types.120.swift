public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RelationAttributes?
        public var id: String?
        public var meta: Datadog.RelationMeta?
        public var relationships: Datadog.RelationRelationships?
        public var subtype: String?
        public var type: String?

        public init(
            attributes: Datadog.RelationAttributes? = nil,
            id: String? = nil,
            meta: Datadog.RelationMeta? = nil,
            relationships: Datadog.RelationRelationships? = nil,
            subtype: String? = nil,
            type: String? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.relationships = relationships
            self.subtype = subtype
            self.type = type
        }
    }
}
