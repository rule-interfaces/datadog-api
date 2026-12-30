public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanIO: Hashable, Sendable, JSON.Coded {
        public var messages: [Datadog.LLMObsSpanMessage]?
        public var value: String?

        public init(messages: [Datadog.LLMObsSpanMessage]? = nil, value: String? = nil) {
            self.messages = messages
            self.value = value
        }
    }
}
