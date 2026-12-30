public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsResponsePage: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}
