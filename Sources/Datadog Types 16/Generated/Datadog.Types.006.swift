public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogsEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AuditLogsEvent]?
        public var links: Datadog.AuditLogsResponseLinks?
        public var meta: Datadog.AuditLogsResponseMetadata?

        public init(data: [Datadog.AuditLogsEvent]? = nil, links: Datadog.AuditLogsResponseLinks? = nil, meta: Datadog.AuditLogsResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
