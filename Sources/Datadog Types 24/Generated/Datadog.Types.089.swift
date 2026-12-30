public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpansResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsSpanData]
        public var meta: Datadog.LLMObsSpansResponseMeta
        public var links: Datadog.LLMObsSpansResponseLinks?

        public init(data: [Datadog.LLMObsSpanData], meta: Datadog.LLMObsSpansResponseMeta, links: Datadog.LLMObsSpansResponseLinks? = nil) {
            self.data = data
            self.meta = meta
            self.links = links
        }
    }
}
