public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantWeight: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var variant: Datadog.Variant?

        public init(
            value: Double,
            variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variant: Datadog.Variant? = nil
        ) {
            self.value = value
            self.variantId = variantId
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.variant = variant
        }
    }
}
