public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EventResponse]?
        public var links: Datadog.EventsListResponseLinks?
        public var meta: Datadog.EventsResponseMetadata?

        public init(data: [Datadog.EventResponse]? = nil, links: Datadog.EventsListResponseLinks? = nil, meta: Datadog.EventsResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
