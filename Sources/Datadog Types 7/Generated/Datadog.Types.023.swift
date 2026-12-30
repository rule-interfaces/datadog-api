public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFiltersListMeta: Hashable, Sendable, JSON.Coded {
        public var offset: Int64
        public var total: Int64

        public init(offset: Int64, total: Int64) {
            self.offset = offset
            self.total = total
        }
    }
}
