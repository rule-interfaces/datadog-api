public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInvestigationsResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var offset: Int64
        public var total: Int64

        public init(limit: Int64, offset: Int64, total: Int64) {
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}
