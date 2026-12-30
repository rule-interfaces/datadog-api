public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSourcemapsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SourcemapItem]
        public var meta: Datadog.SourcemapsListMeta?

        public init(data: [Datadog.SourcemapItem], meta: Datadog.SourcemapsListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
