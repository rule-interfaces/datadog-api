import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalJobListMeta: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int32?

        public init(totalCount: Int32? = nil) {
            self.totalCount = totalCount
        }
    }
}
