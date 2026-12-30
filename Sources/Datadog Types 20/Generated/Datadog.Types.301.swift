public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditFlagConfigurationV2: Hashable, Sendable, JSON.Coded {
        public var allocationKey: String
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var targetingRules: [Datadog.ExperimentsTargetingRule]

        public init(
            allocationKey: String,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            targetingRules: [Datadog.ExperimentsTargetingRule]
        ) {
            self.allocationKey = allocationKey
            self.environmentId = environmentId
            self.featureFlagId = featureFlagId
            self.targetingRules = targetingRules
        }
    }
}
