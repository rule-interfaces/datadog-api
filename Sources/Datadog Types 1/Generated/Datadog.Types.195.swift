public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceDimensionValue: Hashable, Sendable, JSON.Coded {
        public var instanceCount: Int64
        public var spendMicrocents: Int64
        public var value: String

        public init(instanceCount: Int64, spendMicrocents: Int64, value: String) {
            self.instanceCount = instanceCount
            self.spendMicrocents = spendMicrocents
            self.value = value
        }
    }
}
