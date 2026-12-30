public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyTargetRequest: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var model: String?
        public var provider: String?

        public init(id: Int64? = nil, model: String? = nil, provider: String? = nil) {
            self.id = id
            self.model = model
            self.provider = provider
        }
    }
}
