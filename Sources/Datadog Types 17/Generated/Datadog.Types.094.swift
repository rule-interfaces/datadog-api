public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateHoldoutV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var additionalMetricGroups: [Datadog.ExperimentsHoldoutMetricGroupV2]?
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]?
        public var name: String?
        public var splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]?

        public init(
            additionalMetricGroups: [Datadog.ExperimentsHoldoutMetricGroupV2]? = nil,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]? = nil,
            name: String? = nil,
            splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]? = nil
        ) {
            self.additionalMetricGroups = additionalMetricGroups
            self.decisionMetrics = decisionMetrics
            self.name = name
            self.splitByProperties = splitByProperties
        }
    }
}
