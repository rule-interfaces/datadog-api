public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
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

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Experiments.Metrics.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTOArray
            func create(_ request: DatadogContracts3.V2.Experiments.Metrics.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO
            func get(
                metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Metrics.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO
            func update(
                metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.Metrics.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO
            func delete(metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.Metrics: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metrics"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Metrics.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/metrics"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Metrics.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metrics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Metrics.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/metrics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Metrics.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/metrics"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.Metrics {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.Metrics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var search: String?
        public var sort: String?

        public init(include: [String]? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, search: String? = nil, sort: String? = nil) {
            self.include = include
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.search = search
            self.sort = sort
        }
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateMetricV2RequestData

        public init(data: Datadog.ExperimentsCreateMetricV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts3.V2.Experiments.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsUpdateMetricV2RequestData

        public init(data: Datadog.ExperimentsUpdateMetricV2RequestData) {
            self.data = data
        }
    }
}
