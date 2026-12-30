public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesVariantsItems: Hashable, Sendable, JSON.Coded {
        public var isControl: Bool
        public var key: String
        public var weight: Double
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isActive: Bool?
        public var name: String?

        public init(isControl: Bool, key: String, weight: Double, featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, isActive: Bool? = nil, name: String? = nil) {
            self.isControl = isControl
            self.key = key
            self.weight = weight
            self.featureFlagVariantId = featureFlagVariantId
            self.isActive = isActive
            self.name = name
        }
    }
}
