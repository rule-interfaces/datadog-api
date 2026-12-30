public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingClassifierRequest: Hashable, Sendable, JSON.Coded {
        public var confidenceThreshold: Double?
        public var context: String?
        public var model: String?
        public var provider: String?

        public init(confidenceThreshold: Double? = nil, context: String? = nil, model: String? = nil, provider: String? = nil) {
            self.confidenceThreshold = confidenceThreshold
            self.context = context
            self.model = model
            self.provider = provider
        }
    }
}
