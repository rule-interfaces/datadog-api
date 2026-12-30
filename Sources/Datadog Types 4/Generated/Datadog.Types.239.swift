public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsClusteredPoint: Hashable, Sendable, JSON.Coded {
        public var eventId: String
        public var id: String
        public var input: String
        public var isIncluded: Bool
        public var isSuggested: Bool
        public var sessionId: String
        public var spanId: String
        public var topicId: String

        public init(eventId: String, id: String, input: String, isIncluded: Bool, isSuggested: Bool, sessionId: String, spanId: String, topicId: String) {
            self.eventId = eventId
            self.id = id
            self.input = input
            self.isIncluded = isIncluded
            self.isSuggested = isSuggested
            self.sessionId = sessionId
            self.spanId = spanId
            self.topicId = topicId
        }
    }
}
