public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CasesResponseMetaPagination: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var size: Int64?
        public var total: Int64?

        public init(current: Int64? = nil, size: Int64? = nil, total: Int64? = nil) {
            self.current = current
            self.size = size
            self.total = total
        }
    }
}
