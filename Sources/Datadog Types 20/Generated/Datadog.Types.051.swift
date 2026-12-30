public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateMetricSQLModelV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsMetricSQLModelV2DTOData
        public var meta: Datadog.ExperimentsUpdateMetricSQLModelV2ResponseMeta?

        public init(data: Datadog.ExperimentsMetricSQLModelV2DTOData, meta: Datadog.ExperimentsUpdateMetricSQLModelV2ResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
