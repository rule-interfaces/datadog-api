public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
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
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts15.V2.ModelLabApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var artifacts: DatadogContracts15.V2.ModelLabApi.Projects.Artifacts { get }
            var owners: DatadogContracts15.V2.ModelLabApi.Projects.Owners { get }
            var star: DatadogContracts15.V2.ModelLabApi.Projects.Star { get }
            func list(_ query: DatadogContracts15.V2.ModelLabApi.Projects.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ModelLabProjectsResponse
            func get(projectId: Int64) async throws(Datadog.Failure) -> Datadog.ModelLabProjectResponse
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects: HTTP.Interface {}

extension DatadogContracts15.V2.ModelLabApi.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/projects"
        HTTP.Query.form(DatadogContracts15.V2.ModelLabApi.Projects.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/model-lab-api/projects"
        \.projectId
    }
}

extension DatadogContracts15.V2.ModelLabApi.Projects {
    public enum Request {}
}

extension DatadogContracts15.V2.ModelLabApi.Projects.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var filter: String?
        @Named("filter[owner_id]")
        public var filterOwnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[tags]")
        public var filterTags: String?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(
            filter: String? = nil,
            filterOwnerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterTags: String? = nil,
            sort: String? = nil,
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil
        ) {
            self.filter = filter
            self.filterOwnerId = filterOwnerId
            self.filterTags = filterTags
            self.sort = sort
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}
