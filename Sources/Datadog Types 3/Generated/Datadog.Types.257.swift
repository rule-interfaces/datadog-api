public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTODataAttributesPercentileAggregationWarehouseMetricMeasure: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var pipelineColumnSuffix: String?

        public init(id: String? = nil, pipelineColumnSuffix: String? = nil) {
            self.id = id
            self.pipelineColumnSuffix = pipelineColumnSuffix
        }
    }
}
