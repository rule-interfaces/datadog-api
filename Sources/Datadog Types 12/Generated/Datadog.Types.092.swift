public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpansResponseMeta: Hashable, Sendable, JSON.Coded {
        public var elapsed: Int64
        public var page: Datadog.LLMObsSpansResponsePage
        public var requestId: String
        public var status: String

        public init(elapsed: Int64, page: Datadog.LLMObsSpansResponsePage, requestId: String, status: String) {
            self.elapsed = elapsed
            self.page = page
            self.requestId = requestId
            self.status = status
        }
    }
}
