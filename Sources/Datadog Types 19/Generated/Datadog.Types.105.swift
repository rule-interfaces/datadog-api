public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTopAvgMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var metadata: Datadog.UsageTopAvgMetricsMetadata?
        public var usage: [Datadog.UsageTopAvgMetricsHour]?

        public init(metadata: Datadog.UsageTopAvgMetricsMetadata? = nil, usage: [Datadog.UsageTopAvgMetricsHour]? = nil) {
            self.metadata = metadata
            self.usage = usage
        }
    }
}
