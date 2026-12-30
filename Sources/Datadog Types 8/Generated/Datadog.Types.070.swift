public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var lastLoginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mfaEnabled: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var serviceAccount: Bool?
        public var status: String?
        public var title: String?
        public var uuid: String?
        public var verified: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabled: Bool? = nil,
            email: String? = nil,
            handle: String? = nil,
            icon: String? = nil,
            lastLoginTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mfaEnabled: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            serviceAccount: Bool? = nil,
            status: String? = nil,
            title: String? = nil,
            uuid: String? = nil,
            verified: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.disabled = disabled
            self.email = email
            self.handle = handle
            self.icon = icon
            self.lastLoginTime = lastLoginTime
            self.mfaEnabled = mfaEnabled
            self.modifiedAt = modifiedAt
            self.name = name
            self.serviceAccount = serviceAccount
            self.status = status
            self.title = title
            self.uuid = uuid
            self.verified = verified
        }
    }
}
