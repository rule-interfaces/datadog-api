public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var hits: [JSON]?
        public var total: Int64?

        public init(hits: [JSON]? = nil, total: Int64? = nil) {
            self.hits = hits
            self.total = total
        }
    }
}
