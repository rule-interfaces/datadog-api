import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var artifacts: DatadogContracts15.V2.ModelLabApi.Runs.Artifacts { get }
            var pin: DatadogContracts15.V2.ModelLabApi.Runs.Pin { get }
            func list(_ query: DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabRunsResponse
            func get(runId: Int64) async throws(Datadog.Failure) -> Datadog.ModelLabRunResponse
            func update(runId: Int64, _ request: DatadogContracts15.V2.ModelLabApi.Runs.Request.Update) async throws(Datadog.Failure) -> Datadog.ModelLabRunResponse
            func delete(runId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/runs"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/runs"
        \.runId
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/model-lab-api/runs"
        \.runId
        HTTP.Body.json(DatadogContracts15.V2.ModelLabApi.Runs.Request.Update.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/model-lab-api/runs"
        \.runId
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[id]")
        public var filterId: String?
        public var filter: String?
        @Named("filter[owner_id]")
        public var filterOwnerId: String?
        @Named("filter[status]")
        public var filterStatus: DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery.FilterStatus?
        @Named("filter[project_id]")
        public var filterProjectId: Int64?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[params]")
        public var filterParams: String?
        @Named("filter[parent_run_id]")
        public var filterParentRunId: String?
        public var pinnedFirst: Bool?
        public var includePinned: Bool?
        public var includeDescendantMatches: Bool?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(
            filterId: String? = nil,
            filter: String? = nil,
            filterOwnerId: String? = nil,
            filterStatus: DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery.FilterStatus? = nil,
            filterProjectId: Int64? = nil,
            filterTags: String? = nil,
            filterParams: String? = nil,
            filterParentRunId: String? = nil,
            pinnedFirst: Bool? = nil,
            includePinned: Bool? = nil,
            includeDescendantMatches: Bool? = nil,
            sort: String? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil
        ) {
            self.filterId = filterId
            self.filter = filter
            self.filterOwnerId = filterOwnerId
            self.filterStatus = filterStatus
            self.filterProjectId = filterProjectId
            self.filterTags = filterTags
            self.filterParams = filterParams
            self.filterParentRunId = filterParentRunId
            self.pinnedFirst = pinnedFirst
            self.includePinned = includePinned
            self.includeDescendantMatches = includeDescendantMatches
            self.sort = sort
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabRunUpdateDataRequest

        public init(data: Datadog.ModelLabRunUpdateDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending
        case running
        case completed
        case failed
        case killed
        case unresponsive
        case paused
    }
}
