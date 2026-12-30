public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Span]?
        public var links: Datadog.SpansListResponseLinks?
        public var meta: Datadog.SpansListResponseMetadata?

        public init(data: [Datadog.Span]? = nil, links: Datadog.SpansListResponseLinks? = nil, meta: Datadog.SpansListResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
