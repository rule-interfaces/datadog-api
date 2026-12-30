public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SearchSLOResponseData?
        public var links: Datadog.SearchSLOResponseLinks?
        public var meta: Datadog.SearchSLOResponseMeta?

        public init(data: Datadog.SearchSLOResponseData? = nil, links: Datadog.SearchSLOResponseLinks? = nil, meta: Datadog.SearchSLOResponseMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
