public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDataDeletionRequestBodyAttributes: Hashable, Sendable, JSON.Coded {
        public var displayedTotal: Int64
        public var from: Int64
        public var query: [String: String]
        public var to: Int64
        public var indexes: [String]?

        public init(displayedTotal: Int64, from: Int64, query: [String: String], to: Int64, indexes: [String]? = nil) {
            self.displayedTotal = displayedTotal
            self.from = from
            self.query = query
            self.to = to
            self.indexes = indexes
        }
    }
}
