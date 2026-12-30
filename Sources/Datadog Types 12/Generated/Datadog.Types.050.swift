public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorState: Hashable, Sendable, JSON.Coded {
        public var groups: [String: Datadog.MonitorStateGroup]?

        public init(groups: [String: Datadog.MonitorStateGroup]? = nil) {
            self.groups = groups
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSearchResponse: Hashable, Sendable, JSON.Coded {
        public var results: Datadog.MetricSearchResponseResults?

        public init(results: Datadog.MetricSearchResponseResults? = nil) {
            self.results = results
        }
    }
}
