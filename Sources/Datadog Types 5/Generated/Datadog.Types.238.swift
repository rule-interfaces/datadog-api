public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineElasticsearchDestinationDataStream: Hashable, Sendable, JSON.Coded {
        public var autoRouting: Bool?
        public var dataset: String?
        public var dtype: String?
        public var namespace: String?
        public var syncFields: Bool?

        public init(autoRouting: Bool? = nil, dataset: String? = nil, dtype: String? = nil, namespace: String? = nil, syncFields: Bool? = nil) {
            self.autoRouting = autoRouting
            self.dataset = dataset
            self.dtype = dtype
            self.namespace = namespace
            self.syncFields = syncFields
        }
    }
}
