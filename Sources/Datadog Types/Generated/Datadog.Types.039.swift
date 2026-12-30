public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPipelinesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ObservabilityPipelineData]
        public var meta: Datadog.ListPipelinesResponseMeta?

        public init(data: [Datadog.ObservabilityPipelineData], meta: Datadog.ListPipelinesResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
