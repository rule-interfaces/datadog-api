public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_17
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
    public struct MetricCollections: MetricCollections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts8.V2.Experiments.MetricCollections.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTOArray
            func create(_ request: DatadogContracts8.V2.Experiments.MetricCollections.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO
            func get(metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO
            func update(
                metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.MetricCollections.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO
            func delete(metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.MetricCollections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metric-collections"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.MetricCollections.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/metric-collections"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.MetricCollections.Request.Create.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/metric-collections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/metric-collections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts8.V2.Experiments.MetricCollections.Request.Update.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/metric-collections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Request {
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

extension DatadogContracts8.V2.Experiments.MetricCollections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateMetricCollectionV2RequestData

        public init(data: Datadog.ExperimentsCreateMetricCollectionV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.MetricCollections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchMetricCollectionV2RequestData

        public init(data: Datadog.ExperimentsPatchMetricCollectionV2RequestData) {
            self.data = data
        }
    }
}
