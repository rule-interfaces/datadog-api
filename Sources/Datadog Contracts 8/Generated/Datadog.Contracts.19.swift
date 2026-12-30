public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts8.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetricSqlModels: MetricSqlModels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts8.V2.Experiments.MetricSqlModels.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTOArray
            func create(_ request: DatadogContracts8.V2.Experiments.MetricSqlModels.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTO
            func get(
                metricSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.MetricSqlModels.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricSQLModelV2DTO
            func replace(
                metricSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.MetricSqlModels.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsUpdateMetricSQLModelV2Response
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metric-sql-models"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.MetricSqlModels.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/metric-sql-models"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.MetricSqlModels.Request.Create.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metric-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts8.V2.Experiments.MetricSqlModels.Request.GetQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/experiments/metric-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts8.V2.Experiments.MetricSqlModels.Request.Replace.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var sort: String?

        public init(include: [String]? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, sort: String? = nil) {
            self.include = include
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.sort = sort
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData

        public init(data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricSqlModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData

        public init(data: Datadog.ExperimentsCreateMetricSQLModelV2RequestData) {
            self.data = data
        }
    }
}
