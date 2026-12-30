public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultPermissionsOptOut: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var receivesPermissionsFrom: [String]?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultPermissionsOptOut: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            receivesPermissionsFrom: [String]? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.defaultPermissionsOptOut = defaultPermissionsOptOut
            self.modifiedAt = modifiedAt
            self.receivesPermissionsFrom = receivesPermissionsFrom
        }
    }
}
