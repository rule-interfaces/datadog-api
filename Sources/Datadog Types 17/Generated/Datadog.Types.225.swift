public import Datadog_Types_1
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetBatchUpdateUpdateRecord: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expectedOutput: Datadog.AnyValue?
        public var input: Datadog.AnyValue?
        public var metadata: JSON?
        public var tagOperations: Datadog.LLMObsDatasetRecordTagOperations?

        public init(id: String, expectedOutput: Datadog.AnyValue? = nil, input: Datadog.AnyValue? = nil, metadata: JSON? = nil, tagOperations: Datadog.LLMObsDatasetRecordTagOperations? = nil) {
            self.id = id
            self.expectedOutput = expectedOutput
            self.input = input
            self.metadata = metadata
            self.tagOperations = tagOperations
        }
    }
}
