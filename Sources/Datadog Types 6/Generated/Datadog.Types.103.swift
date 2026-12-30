public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var receivesPermissionsFrom: [String]?
        public var userCount: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            receivesPermissionsFrom: [String]? = nil,
            userCount: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.name = name
            self.receivesPermissionsFrom = receivesPermissionsFrom
            self.userCount = userCount
            self.additional = additional
        }
    }
}
