public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitSelectorEntry: Hashable, Sendable, JSON.Coded {
        public var dim: String
        public var perValue: Bool
        public var values: [String]?

        public init(dim: String, perValue: Bool, values: [String]? = nil) {
            self.dim = dim
            self.perValue = perValue
            self.values = values
        }
    }
}
