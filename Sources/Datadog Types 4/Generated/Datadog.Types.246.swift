public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordTagOperations: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?
        public var set: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil, set: [String]? = nil) {
            self.add = add
            self.remove = remove
            self.set = set
        }
    }
}
