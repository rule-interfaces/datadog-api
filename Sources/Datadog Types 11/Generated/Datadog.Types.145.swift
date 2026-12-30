public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentMetricGroupV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var isDecision: Bool?
        public var metrics: [Datadog.ExperimentsExperimentMetricGroupMutationV2DataAttributesMetricsItems]?
        public var migrationMetadata: JSON?
        public var name: String?

        public init(isDecision: Bool? = nil, metrics: [Datadog.ExperimentsExperimentMetricGroupMutationV2DataAttributesMetricsItems]? = nil, migrationMetadata: JSON? = nil, name: String? = nil) {
            self.isDecision = isDecision
            self.metrics = metrics
            self.migrationMetadata = migrationMetadata
            self.name = name
        }
    }
}
