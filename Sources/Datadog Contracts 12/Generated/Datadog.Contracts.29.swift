public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_18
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

extension DatadogContracts12.V2.Integration.MsTeams.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TenantBasedHandles: TenantBasedHandles.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandlesResponse
            func create(
                _ request: DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse
            func get(handleId: String) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse
            func update(
                handleId: String,
                _ request: DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse
            func delete(handleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/ms-teams/configuration/tenant-based-handles"
        HTTP.Query.form(DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/ms-teams/configuration/tenant-based-handles"
        HTTP.Body.json(DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/ms-teams/configuration/tenant-based-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/ms-teams/configuration/tenant-based-handles"
        \.handleId
        HTTP.Body.json(DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/ms-teams/configuration/tenant-based-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var tenantId: String?
        public var name: String?

        public init(tenantId: String? = nil, name: String? = nil) {
            self.tenantId = tenantId
            self.name = name
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsTenantBasedHandleRequestData

        public init(data: Datadog.MicrosoftTeamsTenantBasedHandleRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData

        public init(data: Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData) {
            self.data = data
        }
    }
}
