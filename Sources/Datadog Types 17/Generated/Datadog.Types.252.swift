public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutConfigurationV2: Hashable, Sendable, JSON.Coded {
        public var additionalMetricGroups: [Datadog.ExperimentsHoldoutMetricGroupV2]?
        public var decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]?
        public var splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]?

        public init(
            additionalMetricGroups: [Datadog.ExperimentsHoldoutMetricGroupV2]? = nil,
            decisionMetrics: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesDecisionMetricsItems]? = nil,
            splitByProperties: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesSplitByPropertiesItems]? = nil
        ) {
            self.additionalMetricGroups = additionalMetricGroups
            self.decisionMetrics = decisionMetrics
            self.splitByProperties = splitByProperties
        }
    }
}
