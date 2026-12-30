public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentMetricGroupMutationV2DataAttributesMetricsItems: Hashable, Sendable, JSON.Coded {
        public var isPrimary: Bool
        public var metricId: String
        public var metricName: String

        public init(isPrimary: Bool, metricId: String, metricName: String) {
            self.isPrimary = isPrimary
            self.metricId = metricId
            self.metricName = metricName
        }
    }
}
