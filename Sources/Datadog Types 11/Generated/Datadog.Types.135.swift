public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutMetricGroupV2: Hashable, Sendable, JSON.Coded {
        public var metrics: [Datadog.ExperimentsHoldoutMetricGroupMetricV2]?
        public var name: String?

        public init(metrics: [Datadog.ExperimentsHoldoutMetricGroupMetricV2]? = nil, name: String? = nil) {
            self.metrics = metrics
            self.name = name
        }
    }
}
