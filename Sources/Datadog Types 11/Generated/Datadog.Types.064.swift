public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricCollectionV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var isGuardrail: Bool?
        public var metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]?

        public init(name: String, description: String? = nil, isGuardrail: Bool? = nil, metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]? = nil) {
            self.name = name
            self.description = description
            self.isGuardrail = isGuardrail
            self.metrics = metrics
        }
    }
}
