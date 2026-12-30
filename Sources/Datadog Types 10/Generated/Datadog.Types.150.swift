public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRelatedEntity: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityResponseIncludedRelatedEntityAttributes?
        public var id: String?
        public var meta: Datadog.EntityResponseIncludedRelatedEntityMeta?
        public var type: String?

        public init(attributes: Datadog.EntityResponseIncludedRelatedEntityAttributes? = nil, id: String? = nil, meta: Datadog.EntityResponseIncludedRelatedEntityMeta? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = type
        }
    }
}
