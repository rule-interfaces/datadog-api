public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditFlagConfigurationInputV2: Hashable, Sendable, JSON.Coded {
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetingRules: [Datadog.ExperimentsTargetingRule]?

        public init(
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetingRules: [Datadog.ExperimentsTargetingRule]? = nil
        ) {
            self.environmentId = environmentId
            self.featureFlagId = featureFlagId
            self.targetingRules = targetingRules
        }
    }
}
