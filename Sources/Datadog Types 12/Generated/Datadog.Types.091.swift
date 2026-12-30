public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSearchSpansRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LLMObsSpanFilter?
        public var options: Datadog.LLMObsSpanSearchOptions?
        public var page: Datadog.LLMObsSpanPageQuery?
        public var sort: String?

        public init(filter: Datadog.LLMObsSpanFilter? = nil, options: Datadog.LLMObsSpanSearchOptions? = nil, page: Datadog.LLMObsSpanPageQuery? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
