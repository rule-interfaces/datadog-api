public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModifierEmail: String?
        public var lastModifierName: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var restrictionQuery: String?
        public var roleCount: Int64?
        public var userCount: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModifierEmail: String? = nil,
            lastModifierName: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionQuery: String? = nil,
            roleCount: Int64? = nil,
            userCount: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.lastModifierEmail = lastModifierEmail
            self.lastModifierName = lastModifierName
            self.modifiedAt = modifiedAt
            self.restrictionQuery = restrictionQuery
            self.roleCount = roleCount
            self.userCount = userCount
        }
    }
}
