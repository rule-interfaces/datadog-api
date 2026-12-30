public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgGroupMemberships: OrgGroupMemberships.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts16.V2.OrgGroupMemberships.Bulk { get }
            var bulkDelete: DatadogContracts16.V2.OrgGroupMemberships.BulkDelete { get }
            func list(_ query: DatadogContracts16.V2.OrgGroupMemberships.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipListResponse
            func create(_ request: DatadogContracts16.V2.OrgGroupMemberships.Request.Create) async throws(Datadog.Failure)
            func get(orgGroupMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipResponse
            func update(
                orgGroupMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts16.V2.OrgGroupMemberships.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OrgGroupMembershipResponse
            func delete(orgGroupMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts16.V2.OrgGroupMemberships.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_memberships"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupMemberships.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_group_memberships"
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupMemberships.Request.Create.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_memberships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/org_group_memberships/bulk")
        "api/v2/org_group_memberships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgGroupMemberships.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_group_memberships"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts16.V2.OrgGroupMemberships.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroupMemberships.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[org_uuid]")
        public var filterOrgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?

        public init(
            filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterOrgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterOrgGroupId = filterOrgGroupId
            self.filterOrgUuid = filterOrgUuid
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupMembershipCreateData

        public init(data: Datadog.OrgGroupMembershipCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupMembershipUpdateData

        public init(data: Datadog.OrgGroupMembershipUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroupMemberships.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[org_group_id]")
        public var filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(filterOrgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.filterOrgGroupId = filterOrgGroupId
        }
    }
}
