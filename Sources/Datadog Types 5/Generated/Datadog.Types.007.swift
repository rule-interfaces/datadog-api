public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingDowntime: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var end: Int64?
        public var scope: [String]?
        public var start: Int64?

        public init(id: Int64, end: Int64? = nil, scope: [String]? = nil, start: Int64? = nil) {
            self.id = id
            self.end = end
            self.scope = scope
            self.start = start
        }
    }
}
