public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2RequestDataAttributesDatadogFlagConfiguration: Hashable, Sendable, JSON.Coded {
        public var entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint?
        public var environmentId: String?
        public var featureFlagId: String?
        public var resetOnFeatureFlagChange: Bool?
        public var targetingRules: [Datadog.ExperimentsTargetingRule]?

        public init(
            entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint? = nil,
            environmentId: String? = nil,
            featureFlagId: String? = nil,
            resetOnFeatureFlagChange: Bool? = nil,
            targetingRules: [Datadog.ExperimentsTargetingRule]? = nil
        ) {
            self.entryPoint = entryPoint
            self.environmentId = environmentId
            self.featureFlagId = featureFlagId
            self.resetOnFeatureFlagChange = resetOnFeatureFlagChange
            self.targetingRules = targetingRules
        }
    }
}
