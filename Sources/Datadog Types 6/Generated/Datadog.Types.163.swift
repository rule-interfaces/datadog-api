public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConfigurationAttributes: Hashable, Sendable, JSON.Coded {
        public var assertionConsumerService: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entityId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var idpInitiated: Bool?
        public var jitDomains: [String]?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ssoUrl: String?

        public init(
            assertionConsumerService: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entityId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            idpInitiated: Bool? = nil,
            jitDomains: [String]? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ssoUrl: String? = nil
        ) {
            self.assertionConsumerService = assertionConsumerService
            self.createdAt = createdAt
            self.entityId = entityId
            self.expiresAt = expiresAt
            self.idpInitiated = idpInitiated
            self.jitDomains = jitDomains
            self.modifiedAt = modifiedAt
            self.ssoUrl = ssoUrl
        }
    }
}
