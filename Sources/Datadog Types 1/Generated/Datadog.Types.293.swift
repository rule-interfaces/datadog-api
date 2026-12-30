public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyTarget: Hashable, Sendable, JSON.Coded {
        public var priority: Int64
        public var id: Int64?
        public var model: String?
        public var provider: String?

        public init(priority: Int64, id: Int64? = nil, model: String? = nil, provider: String? = nil) {
            self.priority = priority
            self.id = id
            self.model = model
            self.provider = provider
        }
    }
}
