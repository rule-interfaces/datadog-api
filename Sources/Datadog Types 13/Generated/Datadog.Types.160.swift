public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct RUMArchiveSessionAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var service: String
        public var sessionId: String
        public var timestamp: Int64
        public var accountId: String?
        public var anonymousId: String?
        public var country: String?
        public var recoveryStatus: Datadog.RUMArchiveSessionRecoveryStatus?
        public var userId: String?
        public var version: String?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            service: String,
            sessionId: String,
            timestamp: Int64,
            accountId: String? = nil,
            anonymousId: String? = nil,
            country: String? = nil,
            recoveryStatus: Datadog.RUMArchiveSessionRecoveryStatus? = nil,
            userId: String? = nil,
            version: String? = nil
        ) {
            self.applicationId = applicationId
            self.service = service
            self.sessionId = sessionId
            self.timestamp = timestamp
            self.accountId = accountId
            self.anonymousId = anonymousId
            self.country = country
            self.recoveryStatus = recoveryStatus
            self.userId = userId
            self.version = version
        }
    }
}
