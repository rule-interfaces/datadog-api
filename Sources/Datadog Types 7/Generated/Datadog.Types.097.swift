public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowUserAttributes: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var userName: String
        public var userSysId: String
        public var fullName: String?

        public init(email: String, instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, userName: String, userSysId: String, fullName: String? = nil) {
            self.email = email
            self.instanceId = instanceId
            self.userName = userName
            self.userSysId = userSysId
            self.fullName = fullName
        }
    }
}
