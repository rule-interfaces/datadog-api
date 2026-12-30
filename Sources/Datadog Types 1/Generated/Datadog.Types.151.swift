public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitUsageAttributes: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var limitedRequests: Int64
        public var outputTokens: Int64
        public var requests: Int64
        public var wouldLimitRequests: Int64
        public var canPreviewMatchingTraffic: Bool?
        public var costMicrocents: Int64?

        public init(inputTokens: Int64, limitedRequests: Int64, outputTokens: Int64, requests: Int64, wouldLimitRequests: Int64, canPreviewMatchingTraffic: Bool? = nil, costMicrocents: Int64? = nil) {
            self.inputTokens = inputTokens
            self.limitedRequests = limitedRequests
            self.outputTokens = outputTokens
            self.requests = requests
            self.wouldLimitRequests = wouldLimitRequests
            self.canPreviewMatchingTraffic = canPreviewMatchingTraffic
            self.costMicrocents = costMicrocents
        }
    }
}
