public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64?
        public var page: Datadog.EventsResponseMetadataPage?
        public var requestId: String?
        public var status: String?
        public var warnings: [Datadog.EventsWarning]?

        public init(elapsed: Int64? = nil, page: Datadog.EventsResponseMetadataPage? = nil, requestId: String? = nil, status: String? = nil, warnings: [Datadog.EventsWarning]? = nil) {
            self.elapsed = elapsed
            self.page = page
            self.requestId = requestId
            self.status = status
            self.warnings = warnings
        }
    }
}
