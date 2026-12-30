public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Log]?
        public var links: Datadog.LogsListResponseLinks?
        public var meta: Datadog.LogsResponseMetadata?

        public init(data: [Datadog.Log]? = nil, links: Datadog.LogsListResponseLinks? = nil, meta: Datadog.LogsResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
