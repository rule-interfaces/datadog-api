public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricSQLModelV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsMetricSQLModelV2DTOData

        public init(data: Datadog.ExperimentsMetricSQLModelV2DTOData) {
            self.data = data
        }
    }
}
