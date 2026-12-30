public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditVariantInputV2: Hashable, Sendable, JSON.Coded {
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isActive: Bool?
        public var isFallback: Bool?

        public init(featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, isActive: Bool? = nil, isFallback: Bool? = nil) {
            self.featureFlagVariantId = featureFlagVariantId
            self.isActive = isActive
            self.isFallback = isFallback
        }
    }
}
