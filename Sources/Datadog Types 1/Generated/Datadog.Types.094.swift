public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var totalFilteredCount: Int64?

        public init(totalFilteredCount: Int64? = nil) {
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
