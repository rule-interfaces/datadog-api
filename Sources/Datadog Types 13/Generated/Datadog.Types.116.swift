public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var capabilities: [String]?
        public var claimMatchers: [Datadog.OIDCCloudAuthClaimMatcherCreate]?
        public var identityPattern: String?

        public init(
            providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            capabilities: [String]? = nil,
            claimMatchers: [Datadog.OIDCCloudAuthClaimMatcherCreate]? = nil,
            identityPattern: String? = nil
        ) {
            self.providerId = providerId
            self.capabilities = capabilities
            self.claimMatchers = claimMatchers
            self.identityPattern = identityPattern
        }
    }
}
