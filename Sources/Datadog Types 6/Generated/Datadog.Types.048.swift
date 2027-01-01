public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultPermissionsOptOut: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var receivesPermissionsFrom: [String]?
        public var teamCount: Int64?
        public var userCount: Int32?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultPermissionsOptOut: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            receivesPermissionsFrom: [String]? = nil,
            teamCount: Int64? = nil,
            userCount: Int32? = nil
        ) {
            self.createdAt = createdAt
            self.defaultPermissionsOptOut = defaultPermissionsOptOut
            self.modifiedAt = modifiedAt
            self.name = name
            self.receivesPermissionsFrom = receivesPermissionsFrom
            self.teamCount = teamCount
            self.userCount = userCount
        }
    }
}
