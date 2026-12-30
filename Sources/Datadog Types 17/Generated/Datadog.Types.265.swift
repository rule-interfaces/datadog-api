public import Datadog_Types_1
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentSpanMeta: Hashable, Sendable, JSON.Coded {
        public var error: Datadog.LLMObsExperimentSpanError?
        public var expectedOutput: JSON?
        public var input: Datadog.AnyValue?
        public var output: Datadog.AnyValue?

        public init(error: Datadog.LLMObsExperimentSpanError? = nil, expectedOutput: JSON? = nil, input: Datadog.AnyValue? = nil, output: Datadog.AnyValue? = nil) {
            self.error = error
            self.expectedOutput = expectedOutput
            self.input = input
            self.output = output
        }
    }
}
