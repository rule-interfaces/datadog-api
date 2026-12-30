public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricSQLModelV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsMetricSQLModelV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsMetricSQLModelV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsMetricSQLModelV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .metricSqlModels
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsMetricSQLModelV2DTOData.TypeValue, attributes: Datadog.ExperimentsMetricSQLModelV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsMetricSQLModelV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsMetricSQLModelV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricSqlModels = "metric-sql-models"
    }
}
