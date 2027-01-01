public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_16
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
    public struct Bandits: Bandits.Interface, Sendable {
        public protocol Interface {
            var policies: DatadogContracts3.V2.Experiments.Bandits.Policies { get }
            var results: DatadogContracts3.V2.Experiments.Bandits.Results { get }
            var trafficSummary: DatadogContracts3.V2.Experiments.Bandits.TrafficSummary { get }
            func list(_ query: DatadogContracts3.V2.Experiments.Bandits.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2ListDTOArray
            func create(_ request: DatadogContracts3.V2.Experiments.Bandits.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO
            func get(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO
            func update(
                banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.Bandits.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO
            func delete(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func pause(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func refresh(
                banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Bandits.Request.RefreshQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditRefreshV2DTO
            func resume(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func start(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func stop(banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts3.V2.Experiments.Bandits.Request.Stop) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.Bandits: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Bandits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/bandits"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Bandits.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Bandits.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Bandits.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pause"
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "refresh"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Bandits.Request.RefreshQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Resume: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resume"
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "start"
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/bandits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stop"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Bandits.Request.Stop.self)
    }
}

extension DatadogContracts3.V2.Experiments.Bandits {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.Bandits.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[query]")
        public var filterQuery: String?
        public var sort: String?
        @Named("filter[status]")
        public var filterStatus: [String]?
        @Named("filter[subject_type_id]")
        public var filterSubjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("filter[tags]")
        public var filterTags: [String]?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterQuery: String? = nil,
            sort: String? = nil,
            filterStatus: [String]? = nil,
            filterSubjectTypeId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            filterTags: [String]? = nil
        ) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterQuery = filterQuery
            self.sort = sort
            self.filterStatus = filterStatus
            self.filterSubjectTypeId = filterSubjectTypeId
            self.filterTags = filterTags
        }
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateBanditV2RequestData

        public init(data: Datadog.ExperimentsCreateBanditV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchBanditV2RequestData

        public init(data: Datadog.ExperimentsPatchBanditV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct RefreshQuery: Hashable, Sendable, Form::Form.Coded {
        public var fullRefresh: Bool?

        public init(fullRefresh: Bool? = nil) {
            self.fullRefresh = fullRefresh
        }
    }
}

extension DatadogContracts3.V2.Experiments.Bandits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsStopBanditV2RequestData

        public init(data: Datadog.ExperimentsStopBanditV2RequestData) {
            self.data = data
        }
    }
}
