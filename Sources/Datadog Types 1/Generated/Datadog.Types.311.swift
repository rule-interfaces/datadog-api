public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingClassifier: Hashable, Sendable, JSON.Coded {
        public var confidenceThreshold: Double
        public var model: String
        public var provider: String
        public var context: String?
        public var needsProvider: Bool?

        public init(confidenceThreshold: Double, model: String, provider: String, context: String? = nil, needsProvider: Bool? = nil) {
            self.confidenceThreshold = confidenceThreshold
            self.model = model
            self.provider = provider
            self.context = context
            self.needsProvider = needsProvider
        }
    }
}
