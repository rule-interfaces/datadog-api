import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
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

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamHierarchyLinks: TeamHierarchyLinks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.TeamHierarchyLinks.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinksResponse
            func create(_ request: DatadogContracts13.V2.TeamHierarchyLinks.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinkResponse
            func get(linkId: String) async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinkResponse
            func delete(linkId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks: HTTP.Interface {}

extension DatadogContracts13.V2.TeamHierarchyLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team-hierarchy-links"
        HTTP.Query.form(DatadogContracts13.V2.TeamHierarchyLinks.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team-hierarchy-links"
        HTTP.Body.json(DatadogContracts13.V2.TeamHierarchyLinks.Request.Create.self)
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team-hierarchy-links"
        \.linkId
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team-hierarchy-links"
        \.linkId
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks {
    public enum Request {}
}

extension DatadogContracts13.V2.TeamHierarchyLinks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("filter[parent_team]")
        public var filterParentTeam: String?
        @Named("filter[sub_team]")
        public var filterSubTeam: String?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, filterParentTeam: String? = nil, filterSubTeam: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.filterParentTeam = filterParentTeam
            self.filterSubTeam = filterSubTeam
        }
    }
}

extension DatadogContracts13.V2.TeamHierarchyLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamHierarchyLinkCreate

        public init(data: Datadog.TeamHierarchyLinkCreate) {
            self.data = data
        }
    }
}
