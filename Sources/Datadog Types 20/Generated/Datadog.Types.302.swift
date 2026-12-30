public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfiguration: Hashable, Sendable, JSON.Coded {
        public var allocationKey: String?
        public var entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint?
        public var environmentId: String?
        public var featureFlagId: String?
        public var targetingRules: [Datadog.ExperimentsTargetingRule]?

        public init(
            allocationKey: String? = nil,
            entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint? = nil,
            environmentId: String? = nil,
            featureFlagId: String? = nil,
            targetingRules: [Datadog.ExperimentsTargetingRule]? = nil
        ) {
            self.allocationKey = allocationKey
            self.entryPoint = entryPoint
            self.environmentId = environmentId
            self.featureFlagId = featureFlagId
            self.targetingRules = targetingRules
        }
    }
}
