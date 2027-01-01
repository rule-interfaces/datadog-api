public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesMetricGroupsItems: Hashable, Sendable, JSON.Coded {
        public var isDecision: Bool?
        public var metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]?
        public var name: String?

        public init(isDecision: Bool? = nil, metrics: [Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributesMetricsItems]? = nil, name: String? = nil) {
            self.isDecision = isDecision
            self.metrics = metrics
            self.name = name
        }
    }
}
