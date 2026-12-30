import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkflowsResponseMetaPage: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64?
        @Named("totalFilteredCount")
        public var totalFilteredCount: Int64?

        public init(totalCount: Int64? = nil, totalFilteredCount: Int64? = nil) {
            self.totalCount = totalCount
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
