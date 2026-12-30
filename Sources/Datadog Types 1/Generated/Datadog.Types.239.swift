public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTargetAttributes: Hashable, Sendable, JSON.Coded {
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
        }
    }
}
