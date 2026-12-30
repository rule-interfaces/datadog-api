public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesDatadogFlagConfiguration: Hashable, Sendable, JSON.Coded {
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var targetingRules: [Datadog.ExperimentsTargetingRule]
        public var entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint?
        public var resetOnFeatureFlagChange: Bool?

        public init(
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            targetingRules: [Datadog.ExperimentsTargetingRule],
            entryPoint: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint? = nil,
            resetOnFeatureFlagChange: Bool? = nil
        ) {
            self.environmentId = environmentId
            self.featureFlagId = featureFlagId
            self.targetingRules = targetingRules
            self.entryPoint = entryPoint
            self.resetOnFeatureFlagChange = resetOnFeatureFlagChange
        }
    }
}
