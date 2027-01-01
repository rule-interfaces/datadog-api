public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinksListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var total: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil, total: Int64? = nil) {
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}
