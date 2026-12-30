public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricSQLModelV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsUpdateMetricSQLModelV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateMetricSQLModelV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsUpdateMetricSQLModelV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metricSqlModels
        }

        private init(attributes: Datadog.ExperimentsUpdateMetricSQLModelV2RequestDataAttributes, type: Datadog.ExperimentsCreateMetricSQLModelV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateMetricSQLModelV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateMetricSQLModelV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricSqlModels = "metric-sql-models"
    }
}
