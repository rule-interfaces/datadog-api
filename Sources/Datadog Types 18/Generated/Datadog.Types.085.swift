public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorGroupSearchResponse: Hashable, Sendable, JSON.Coded {
        public var counts: Datadog.MonitorGroupSearchResponseCounts?
        public var groups: [Datadog.MonitorGroupSearchResult]?
        public var metadata: Datadog.MonitorSearchResponseMetadata?

        public init(counts: Datadog.MonitorGroupSearchResponseCounts? = nil, groups: [Datadog.MonitorGroupSearchResult]? = nil, metadata: Datadog.MonitorSearchResponseMetadata? = nil) {
            self.counts = counts
            self.groups = groups
            self.metadata = metadata
        }
    }
}
