public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRowResourceArrayMeta: Hashable, Sendable, JSON.Coded {
        public var foundCount: Int64
        public var notFound: [String]
        public var requestedCount: Int64

        public init(foundCount: Int64, notFound: [String], requestedCount: Int64) {
            self.foundCount = foundCount
            self.notFound = notFound
            self.requestedCount = requestedCount
        }
    }
}
