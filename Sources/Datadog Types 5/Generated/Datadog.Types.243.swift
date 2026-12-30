public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOpenSearchDestinationDataStream: Hashable, Sendable, JSON.Coded {
        public var dataset: String?
        public var dtype: String?
        public var namespace: String?

        public init(dataset: String? = nil, dtype: String? = nil, namespace: String? = nil) {
            self.dataset = dataset
            self.dtype = dtype
            self.namespace = namespace
        }
    }
}
