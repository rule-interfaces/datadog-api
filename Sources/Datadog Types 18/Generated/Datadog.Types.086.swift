public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSearchResponse: Hashable, Sendable, JSON.Coded {
        public var counts: Datadog.MonitorSearchResponseCounts?
        public var metadata: Datadog.MonitorSearchResponseMetadata?
        public var monitors: [Datadog.MonitorSearchResult]?

        public init(counts: Datadog.MonitorSearchResponseCounts? = nil, metadata: Datadog.MonitorSearchResponseMetadata? = nil, monitors: [Datadog.MonitorSearchResult]? = nil) {
            self.counts = counts
            self.metadata = metadata
            self.monitors = monitors
        }
    }
}
