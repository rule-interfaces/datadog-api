public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMetadata: Hashable, Sendable, JSON.Coded {
        public var origin: Datadog.MetricOrigin?

        public init(origin: Datadog.MetricOrigin? = nil) {
            self.origin = origin
        }
    }
}
