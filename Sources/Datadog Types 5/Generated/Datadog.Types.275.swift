public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookSplitBy: Hashable, Sendable, JSON.Coded {
        public var keys: [String]
        public var tags: [String]

        public init(keys: [String], tags: [String]) {
            self.keys = keys
            self.tags = tags
        }
    }
}
