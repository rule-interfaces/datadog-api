public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthRemediationStep: Hashable, Sendable, JSON.Coded {
        public var order: Int32
        public var text: String

        public init(order: Int32, text: String) {
            self.order = order
            self.text = text
        }
    }
}
