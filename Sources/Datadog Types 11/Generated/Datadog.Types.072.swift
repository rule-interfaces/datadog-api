public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentMetricGroupV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var metrics: [Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributesMetricsItems]?
        public var migrationMetadata: JSON?
        public var name: String?

        public init(metrics: [Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributesMetricsItems]? = nil, migrationMetadata: JSON? = nil, name: String? = nil) {
            self.metrics = metrics
            self.migrationMetadata = migrationMetadata
            self.name = name
        }
    }
}
