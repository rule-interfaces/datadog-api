public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfig: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var sort: Datadog.SplitSort
        public var splitDimensions: [Datadog.SplitDimension]
        public var staticSplits: [[Datadog.SplitVectorEntryItem]]?

        public init(limit: Int64, sort: Datadog.SplitSort, splitDimensions: [Datadog.SplitDimension], staticSplits: [[Datadog.SplitVectorEntryItem]]? = nil) {
            self.limit = limit
            self.sort = sort
            self.splitDimensions = splitDimensions
            self.staticSplits = staticSplits
        }
    }
}
