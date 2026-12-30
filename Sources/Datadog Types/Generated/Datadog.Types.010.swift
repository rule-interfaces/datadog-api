public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_20
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEntityCatalogResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EntityData]?
        public var included: [Datadog.ListEntityCatalogResponseIncludedItem]?
        public var links: Datadog.ListEntityCatalogResponseLinks?
        public var meta: Datadog.EntityResponseMeta?

        public init(
            data: [Datadog.EntityData]? = nil,
            included: [Datadog.ListEntityCatalogResponseIncludedItem]? = nil,
            links: Datadog.ListEntityCatalogResponseLinks? = nil,
            meta: Datadog.EntityResponseMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
