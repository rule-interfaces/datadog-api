public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsBanditTrafficVariantV2: Hashable, Sendable, JSON.Coded {
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var observations: Int64
        public var subjects: Int64
        public var variantKey: String?

        public init(featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, observations: Int64, subjects: Int64, variantKey: String? = nil) {
            self.featureFlagVariantId = featureFlagVariantId
            self.observations = observations
            self.subjects = subjects
            self.variantKey = variantKey
        }
    }
}
