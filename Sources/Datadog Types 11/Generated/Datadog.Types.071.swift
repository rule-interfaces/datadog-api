public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentMetricGroupV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var metrics: [Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributesMetricsItems]?
        public var migrationMetadata: JSON?

        public init(name: String, metrics: [Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributesMetricsItems]? = nil, migrationMetadata: JSON? = nil) {
            self.name = name
            self.metrics = metrics
            self.migrationMetadata = migrationMetadata
        }
    }
}
