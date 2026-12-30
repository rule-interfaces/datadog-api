public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_4
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRelationCatalogResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RelationResponse]?
        public var included: [Datadog.EntityData]?
        public var links: Datadog.ListRelationCatalogResponseLinks?
        public var meta: Datadog.RelationResponseMeta?

        public init(data: [Datadog.RelationResponse]? = nil, included: [Datadog.EntityData]? = nil, links: Datadog.ListRelationCatalogResponseLinks? = nil, meta: Datadog.RelationResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
