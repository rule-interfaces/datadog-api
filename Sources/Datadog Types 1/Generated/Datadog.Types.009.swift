public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsQueryFilter: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var includeInternalEvents: Bool?
        public var query: String?
        public var to: String?

        public init(from: String? = nil, includeInternalEvents: Bool? = nil, query: String? = nil, to: String? = nil) {
            self.from = from
            self.includeInternalEvents = includeInternalEvents
            self.query = query
            self.to = to
        }
    }
}
