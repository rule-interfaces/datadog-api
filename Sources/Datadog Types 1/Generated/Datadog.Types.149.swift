public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstancesSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var instanceCount: Int64
        public var limitingCount: Int64
        public var maxUtilization: Double
        public var nearLimitCount: Int64
        public var rateLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var truncated: Bool
        public var limitedRequests: Int64?
        public var scopeRestricted: Bool?
        public var wouldLimitRequests: Int64?

        public init(
            instanceCount: Int64,
            limitingCount: Int64,
            maxUtilization: Double,
            nearLimitCount: Int64,
            rateLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            truncated: Bool,
            limitedRequests: Int64? = nil,
            scopeRestricted: Bool? = nil,
            wouldLimitRequests: Int64? = nil
        ) {
            self.instanceCount = instanceCount
            self.limitingCount = limitingCount
            self.maxUtilization = maxUtilization
            self.nearLimitCount = nearLimitCount
            self.rateLimitId = rateLimitId
            self.truncated = truncated
            self.limitedRequests = limitedRequests
            self.scopeRestricted = scopeRestricted
            self.wouldLimitRequests = wouldLimitRequests
        }
    }
}
