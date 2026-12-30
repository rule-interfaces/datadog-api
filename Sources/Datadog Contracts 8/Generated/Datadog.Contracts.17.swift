public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_3
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct Holdouts: Holdouts.Interface, Sendable {
        public protocol Interface {
            var analysisPlan: DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan { get }
            var experiments: DatadogContracts8.V2.Experiments.Holdouts.Experiments { get }
            var results: DatadogContracts8.V2.Experiments.Holdouts.Results { get }
            var runs: DatadogContracts8.V2.Experiments.Holdouts.Runs { get }
            func list(_ query: DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTOArray
            func create(_ request: DatadogContracts8.V2.Experiments.Holdouts.Request.CreateRequest) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTO
            func get(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts8.V2.Experiments.Holdouts.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTO
            func update(
                holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.Holdouts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2MutationResponse
            func delete(holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func list(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentHoldoutV2DTOArray
            func create(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts8.V2.Experiments.Holdouts.Request.CreateExperimentId) async throws(Datadog.Failure)
            func replace(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts8.V2.Experiments.Holdouts.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentHoldoutV2DTOArray
            func delete(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts: HTTP.Interface {}

extension DatadogContracts8.V2.Experiments.Holdouts.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/holdouts"
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/holdouts"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Holdouts.Request.CreateRequest.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts8.V2.Experiments.Holdouts.Request.GetQuery.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Holdouts.Request.Update.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.DeleteHoldoutId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.ListExperimentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/experiments/bandits/{}",
            "api/v2/experiments/exposure-sql-models/{}",
            "api/v2/experiments/holdouts/{}",
            "api/v2/experiments/metric-collections/{}",
            "api/v2/experiments/metric-sql-models/{}",
            "api/v2/experiments/metrics/{}",
            "api/v2/experiments/protocols/{}",
            "api/v2/experiments/subject-types/{}"
        )
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holdouts"
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.CreateExperimentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holdouts"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Holdouts.Request.CreateExperimentId.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("api/v2/experiments/exposure-sql-models/{}", "api/v2/experiments/metric-sql-models/{}", "api/v2/experiments/protocols/{}")
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holdouts"
        HTTP.Body.json(DatadogContracts8.V2.Experiments.Holdouts.Request.Replace.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.DeleteExperimentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts {
    public enum Request {}
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var search: String?
        public var status: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.Status]?
        public var usesDatadogFeatureFlags: Bool?
        public var type: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.TypeValue]?
        public var subjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var eligibleForExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sort: String?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            search: String? = nil,
            status: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.Status]? = nil,
            usesDatadogFeatureFlags: Bool? = nil,
            type: [DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.TypeValue]? = nil,
            subjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            eligibleForExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sort: String? = nil
        ) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.search = search
            self.status = status
            self.usesDatadogFeatureFlags = usesDatadogFeatureFlags
            self.type = type
            self.subjectTypeId = subjectTypeId
            self.eligibleForExperimentId = eligibleForExperimentId
            self.sort = sort
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateHoldoutV2RequestData

        public init(data: Datadog.ExperimentsCreateHoldoutV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsUpdateHoldoutV2RequestData

        public init(data: Datadog.ExperimentsUpdateHoldoutV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExperimentId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsAttachExperimentHoldoutV2RequestData

        public init(data: Datadog.ExperimentsAttachExperimentHoldoutV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData

        public init(data: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case including = "INCLUDING"
        case waitingForAnalysis = "WAITING_FOR_ANALYSIS"
        case analysing = "ANALYSING"
        case complete = "COMPLETE"
    }
}

extension DatadogContracts8.V2.Experiments.Holdouts.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case global = "GLOBAL"
        case selective = "SELECTIVE"
    }
}
