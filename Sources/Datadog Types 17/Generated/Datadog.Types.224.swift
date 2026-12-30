public import Datadog_Types_1
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetBatchUpdateInsertRecord: Hashable, Sendable, JSON.Coded {
        public var expectedOutput: Datadog.AnyValue?
        public var id: String?
        public var input: Datadog.AnyValue?
        public var metadata: JSON?
        public var tagOperations: Datadog.LLMObsDatasetRecordTagOperations?
        public var tags: [String]?

        public init(
            expectedOutput: Datadog.AnyValue? = nil,
            id: String? = nil,
            input: Datadog.AnyValue? = nil,
            metadata: JSON? = nil,
            tagOperations: Datadog.LLMObsDatasetRecordTagOperations? = nil,
            tags: [String]? = nil
        ) {
            self.expectedOutput = expectedOutput
            self.id = id
            self.input = input
            self.metadata = metadata
            self.tagOperations = tagOperations
            self.tags = tags
        }
    }
}
