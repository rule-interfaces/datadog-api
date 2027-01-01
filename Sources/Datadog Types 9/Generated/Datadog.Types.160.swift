public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantWeightRequest: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var variantKey: String?

        public init(value: Double, variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, variantKey: String? = nil) {
            self.value = value
            self.variantId = variantId
            self.variantKey = variantKey
        }
    }
}
