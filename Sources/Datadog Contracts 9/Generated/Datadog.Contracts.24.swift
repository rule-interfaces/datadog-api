public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_20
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

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var items: DatadogContracts9.V2.Folders.Items { get }
            var relationships: DatadogContracts9.V2.Folders.Relationships { get }
            func list(_ query: DatadogContracts9.V2.Folders.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FolderListResponse
            func create(_ request: DatadogContracts9.V2.Folders.Request.Create) async throws(Datadog.Failure) -> Datadog.FolderResponse
            func get(folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts9.V2.Folders.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse
            func update(folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts9.V2.Folders.Request.Update) async throws(Datadog.Failure) -> Datadog.FolderResponse
            func delete(folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts9.V2.Folders: HTTP.Interface {}

extension DatadogContracts9.V2.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/folders"
        HTTP.Query.form(DatadogContracts9.V2.Folders.Request.ListQuery.self)
    }
}

extension DatadogContracts9.V2.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/folders"
        HTTP.Body.json(DatadogContracts9.V2.Folders.Request.Create.self)
    }
}

extension DatadogContracts9.V2.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts9.V2.Folders.Request.GetQuery.self)
    }
}

extension DatadogContracts9.V2.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts9.V2.Folders.Request.Update.self)
    }
}

extension DatadogContracts9.V2.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts9.V2.Folders {
    public enum Request {}
}

extension DatadogContracts9.V2.Folders.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[favorited]")
        public var filterFavorited: Bool?
        @Named("filter[q]")
        public var filterQ: String?
        @Named("filter[author_id]")
        public var filterAuthorId: String?
        @Named("filter[team_id]")
        public var filterTeamId: String?
        @Named("filter[root_only]")
        public var filterRootOnly: Bool?
        @Named("filter[resource_id]")
        public var filterResourceId: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?

        public init(
            filterFavorited: Bool? = nil,
            filterQ: String? = nil,
            filterAuthorId: String? = nil,
            filterTeamId: String? = nil,
            filterRootOnly: Bool? = nil,
            filterResourceId: String? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterFavorited = filterFavorited
            self.filterQ = filterQ
            self.filterAuthorId = filterAuthorId
            self.filterTeamId = filterTeamId
            self.filterRootOnly = filterRootOnly
            self.filterResourceId = filterResourceId
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
        }
    }
}

extension DatadogContracts9.V2.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderCreateData

        public init(data: Datadog.FolderCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Folders.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts9.V2.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderUpdateData

        public init(data: Datadog.FolderUpdateData) {
            self.data = data
        }
    }
}
