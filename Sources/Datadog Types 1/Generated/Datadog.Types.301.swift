public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelAutomaticPricingSource: Hashable, Sendable, JSON.Coded {
        public var matchMethod: String
        public var modelId: String
        public var name: String
        public var providerId: String
        public var revision: String

        public init(matchMethod: String, modelId: String, name: String, providerId: String, revision: String) {
            self.matchMethod = matchMethod
            self.modelId = modelId
            self.name = name
            self.providerId = providerId
            self.revision = revision
        }
    }
}
