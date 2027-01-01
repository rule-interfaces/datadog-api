public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var principals: [String]?
        public var productFilters: [Datadog.FiltersPerProduct]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            principals: [String]? = nil,
            productFilters: [Datadog.FiltersPerProduct]? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.name = name
            self.principals = principals
            self.productFilters = productFilters
        }
    }
}
