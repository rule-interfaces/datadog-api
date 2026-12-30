public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstanceAttributes: Hashable, Sendable, JSON.Coded {
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var inputTokens: Int64
        public var instanceKey: String
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var limitedRequests: Int64
        public var outputTokens: Int64
        public var rateLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var requests: Int64
        public var splitDims: [String: String]
        public var usageKnown: Bool
        public var utilization: Double
        public var wouldLimitRequests: Int64
        public var costMicrocents: Int64?
        public var costMicrocentsPerMinute: Int64?
        public var inputTokensPerMinute: Int64?
        public var outputTokensPerMinute: Int64?
        public var requestsPerMinute: Int64?

        public init(
            firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            inputTokens: Int64,
            instanceKey: String,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            limitedRequests: Int64,
            outputTokens: Int64,
            rateLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            requests: Int64,
            splitDims: [String: String],
            usageKnown: Bool,
            utilization: Double,
            wouldLimitRequests: Int64,
            costMicrocents: Int64? = nil,
            costMicrocentsPerMinute: Int64? = nil,
            inputTokensPerMinute: Int64? = nil,
            outputTokensPerMinute: Int64? = nil,
            requestsPerMinute: Int64? = nil
        ) {
            self.firstSeen = firstSeen
            self.inputTokens = inputTokens
            self.instanceKey = instanceKey
            self.lastSeen = lastSeen
            self.limitedRequests = limitedRequests
            self.outputTokens = outputTokens
            self.rateLimitId = rateLimitId
            self.requests = requests
            self.splitDims = splitDims
            self.usageKnown = usageKnown
            self.utilization = utilization
            self.wouldLimitRequests = wouldLimitRequests
            self.costMicrocents = costMicrocents
            self.costMicrocentsPerMinute = costMicrocentsPerMinute
            self.inputTokensPerMinute = inputTokensPerMinute
            self.outputTokensPerMinute = outputTokensPerMinute
            self.requestsPerMinute = requestsPerMinute
        }
    }
}
