public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitDimension: Hashable, Sendable, JSON.Coded {
        public var oneGraphPer: String

        public init(oneGraphPer: String) {
            self.oneGraphPer = oneGraphPer
        }
    }
}
