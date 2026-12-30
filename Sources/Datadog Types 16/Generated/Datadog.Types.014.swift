public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CIAppPipelineEvent]?
        public var links: Datadog.CIAppResponseLinks?
        public var meta: Datadog.CIAppResponseMetadataWithPagination?

        public init(data: [Datadog.CIAppPipelineEvent]? = nil, links: Datadog.CIAppResponseLinks? = nil, meta: Datadog.CIAppResponseMetadataWithPagination? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
