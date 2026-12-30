public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var capabilities: [String]?
        public var claimMatchers: [Datadog.OIDCCloudAuthClaimMatcher]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identityPattern: String?
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            capabilities: [String]? = nil,
            claimMatchers: [Datadog.OIDCCloudAuthClaimMatcher]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identityPattern: String? = nil,
            providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.capabilities = capabilities
            self.claimMatchers = claimMatchers
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.identityPattern = identityPattern
            self.providerId = providerId
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
