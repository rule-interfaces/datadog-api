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
    public struct WorkflowsWebhookHandles: WorkflowsWebhookHandles.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandlesResponse
            func create(
                _ request: DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse
            func get(handleId: String) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse
            func update(
                handleId: String,
                _ request: DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponse
            func delete(handleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/ms-teams/configuration/workflows-webhook-handles"
        HTTP.Query.form(DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/ms-teams/configuration/workflows-webhook-handles"
        HTTP.Body.json(DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/ms-teams/configuration/workflows-webhook-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/ms-teams/configuration/workflows-webhook-handles"
        \.handleId
        HTTP.Body.json(DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/ms-teams/configuration/workflows-webhook-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData

        public init(data: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData

        public init(data: Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData) {
            self.data = data
        }
    }
}
