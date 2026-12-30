public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgId: Int64?
        public var primaryColumnName: String?
        public var signature: String?
        public var storeId: String?
        public var value: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgId: Int64? = nil,
            primaryColumnName: String? = nil,
            signature: String? = nil,
            storeId: String? = nil,
            value: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.orgId = orgId
            self.primaryColumnName = primaryColumnName
            self.signature = signature
            self.storeId = storeId
            self.value = value
        }
    }
}
