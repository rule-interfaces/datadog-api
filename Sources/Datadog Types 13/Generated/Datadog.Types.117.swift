public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthPersonaMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var accountUuid: String
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var claimMatchers: [Datadog.OIDCCloudAuthClaimMatcherCreate]?
        public var identityPattern: String?

        public init(accountUuid: String, providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, claimMatchers: [Datadog.OIDCCloudAuthClaimMatcherCreate]? = nil, identityPattern: String? = nil) {
            self.accountUuid = accountUuid
            self.providerId = providerId
            self.claimMatchers = claimMatchers
            self.identityPattern = identityPattern
        }
    }
}
