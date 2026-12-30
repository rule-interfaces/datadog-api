public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordItem: Hashable, Sendable, JSON.Coded {
        public var expectedOutput: Datadog.AnyValue?
        public var input: Datadog.AnyValue?
        public var metadata: JSON?

        public init(expectedOutput: Datadog.AnyValue? = nil, input: Datadog.AnyValue? = nil, metadata: JSON? = nil) {
            self.expectedOutput = expectedOutput
            self.input = input
            self.metadata = metadata
        }
    }
}
