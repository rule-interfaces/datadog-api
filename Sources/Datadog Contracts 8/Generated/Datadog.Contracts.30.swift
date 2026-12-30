public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_24
public import Datadog_Types_3
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var bandits: DatadogContracts8.V2.Experiments.Bandits { get }
            var exposureSqlModels: DatadogContracts8.V2.Experiments.ExposureSqlModels { get }
            var holdouts: DatadogContracts8.V2.Experiments.Holdouts { get }
            var metricCollections: DatadogContracts8.V2.Experiments.MetricCollections { get }
            var metricSqlModels: DatadogContracts8.V2.Experiments.MetricSqlModels { get }
            var metrics: DatadogContracts8.V2.Experiments.Metrics { get }
            var protocols: DatadogContracts8.V2.Experiments.Protocols { get }
            var results: DatadogContracts8.V2.Experiments.Results { get }
            var subjectTypes: DatadogContracts8.V2.Experiments.SubjectTypes { get }
            var analysisPlan: DatadogContracts8.V2.Experiments.AnalysisPlan { get }
            var diagnostics: DatadogContracts8.V2.Experiments.Diagnostics { get }
            var metricGroups: DatadogContracts8.V2.Experiments.MetricGroups { get }
            var trafficSummary: DatadogContracts8.V2.Experiments.TrafficSummary { get }
            func list(_ query: DatadogContracts8.V2.Experiments.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2ListDTOArray
            func create(_ request: DatadogContracts8.V2.Experiments.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2DTO
            func get(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2DTO
            func update(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsPatchExperimentV2Response
            func delete(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func cancel(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts8.V2.Experiments.Request.Cancel) async throws(Datadog.Failure)
            func conclude(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts8.V2.Experiments.Request.Conclude) async throws(Datadog.Failure)
            func start(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts8.V2.Experiments.Request.Start) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts8.V2.Experiments: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Request.Create.self)
    }
}

extension DatadogContracts8.V2.Experiments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/experiments/bandits",
            "api/v2/experiments/exposure-sql-models",
            "api/v2/experiments/holdouts",
            "api/v2/experiments/metric-collections",
            "api/v2/experiments/metric-sql-models",
            "api/v2/experiments/metrics",
            "api/v2/experiments/protocols",
            "api/v2/experiments/subject-types"
        )
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Request.Update.self)
    }
}

extension DatadogContracts8.V2.Experiments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Request.Cancel.self)
    }
}

extension DatadogContracts8.V2.Experiments.Conclude: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "conclude"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Request.Conclude.self)
    }
}

extension DatadogContracts8.V2.Experiments.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "start"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Request.Start.self)
    }
}

extension DatadogContracts8.V2.Experiments {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var concludedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var protocolId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var resultsUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resultsUpdatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var search: String?
        public var sort: String?
        public var status: [String]?
        public var tags: [String]?

        public init(
            concludedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil,
            protocolId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            resultsUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resultsUpdatedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            search: String? = nil,
            sort: String? = nil,
            status: [String]? = nil,
            tags: [String]? = nil
        ) {
            self.concludedSince = concludedSince
            self.createdSince = createdSince
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.protocolId = protocolId
            self.resultsUpdatedBefore = resultsUpdatedBefore
            self.resultsUpdatedSince = resultsUpdatedSince
            self.search = search
            self.sort = sort
            self.status = status
            self.tags = tags
        }
    }
}

extension DatadogContracts8.V2.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateExperimentV2RequestData

        public init(data: Datadog.ExperimentsCreateExperimentV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchExperimentV2RequestData

        public init(data: Datadog.ExperimentsPatchExperimentV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCancelExperimentV2RequestData

        public init(data: Datadog.ExperimentsCancelExperimentV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conclude: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsConcludeExperimentV2RequestData

        public init(data: Datadog.ExperimentsConcludeExperimentV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsStartExperimentV2RequestData

        public init(data: Datadog.ExperimentsStartExperimentV2RequestData) {
            self.data = data
        }
    }
}
