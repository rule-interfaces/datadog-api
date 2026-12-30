public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchMetricCollectionV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var isGuardrail: Bool?
        public var metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]?
        public var name: String?

        public init(description: String? = nil, isGuardrail: Bool? = nil, metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]? = nil, name: String? = nil) {
            self.description = description
            self.isGuardrail = isGuardrail
            self.metrics = metrics
            self.name = name
        }
    }
}
