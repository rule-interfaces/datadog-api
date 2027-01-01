public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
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

extension DatadogContracts13.V1.Dashboard.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitation: Invitation.Interface, Sendable {
        public protocol Interface {
            func get(token: String, _ query: DatadogContracts13.V1.Dashboard.Public.Invitation.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SharedDashboardInvites
            func create(token: String, _ request: DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Create) async throws(Datadog.Failure) -> Datadog.SharedDashboardInvites
            func delete(token: String, _ request: DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation: HTTP.Interface {}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard/public"
        \.token
        "invitation"
        HTTP.Query.form(DatadogContracts13.V1.Dashboard.Public.Invitation.Request.GetQuery.self)
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dashboard/public"
        \.token
        "invitation"
        HTTP.Body.json(DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Create.self)
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dashboard/public"
        \.token
        "invitation"
        HTTP.Body.json(DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Delete.self)
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation {
    public enum Request {}
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageSize: Int64?
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SharedDashboardInvitesData
        public var meta: Datadog.SharedDashboardInvitesMeta?

        public init(data: Datadog.SharedDashboardInvitesData, meta: Datadog.SharedDashboardInvitesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts13.V1.Dashboard.Public.Invitation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SharedDashboardInvitesData
        public var meta: Datadog.SharedDashboardInvitesMeta?

        public init(data: Datadog.SharedDashboardInvitesData, meta: Datadog.SharedDashboardInvitesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
