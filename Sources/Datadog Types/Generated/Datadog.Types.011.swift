public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertCatalogEntityResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EntityData]?
        public var included: [Datadog.EntityResponseIncludedSchema]?
        public var meta: Datadog.EntityResponseMeta?

        public init(data: [Datadog.EntityData]? = nil, included: [Datadog.EntityResponseIncludedSchema]? = nil, meta: Datadog.EntityResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
