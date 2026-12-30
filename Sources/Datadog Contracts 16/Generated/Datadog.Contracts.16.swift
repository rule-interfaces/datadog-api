public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgGroups: OrgGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.OrgGroups.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgGroupListResponse
            func create(_ request: DatadogContracts16.V2.OrgGroups.Request.Create) async throws(Datadog.Failure) -> Datadog.OrgGroupResponse
            func get(orgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OrgGroupResponse
            func update(orgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts16.V2.OrgGroups.Request.Update) async throws(Datadog.Failure) -> Datadog.OrgGroupResponse
            func delete(orgGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgGroups: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_groups"
        HTTP.Query.form(DatadogContracts16.V2.OrgGroups.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org_groups"
        HTTP.Body.json(DatadogContracts16.V2.OrgGroups.Request.Create.self)
    }
}

extension DatadogContracts16.V2.OrgGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts16.V2.OrgGroups.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts16.V2.OrgGroups {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgGroups.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?
        public var sort: String?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, sort: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.sort = sort
        }
    }
}

extension DatadogContracts16.V2.OrgGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupCreateData

        public init(data: Datadog.OrgGroupCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.OrgGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupUpdateData

        public init(data: Datadog.OrgGroupUpdateData) {
            self.data = data
        }
    }
}
