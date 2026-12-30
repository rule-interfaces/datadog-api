public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsBanditVariantV2: Hashable, Sendable, JSON.Coded {
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isActive: Bool
        public var isFallback: Bool
        public var key: String?
        public var name: String?

        public init(featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, isActive: Bool, isFallback: Bool, key: String? = nil, name: String? = nil) {
            self.featureFlagVariantId = featureFlagVariantId
            self.isActive = isActive
            self.isFallback = isFallback
            self.key = key
            self.name = name
        }
    }
}
