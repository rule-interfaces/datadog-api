public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentSpanError: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var stack: String?
        public var type: String?

        public init(message: String? = nil, stack: String? = nil, type: String? = nil) {
            self.message = message
            self.stack = stack
            self.type = type
        }
    }
}
