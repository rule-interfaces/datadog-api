public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration.MsTeams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var channel: DatadogContracts6.V2.Integration.MsTeams.Configuration.Channel { get }
            var tenantBasedHandles: DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles { get }
            var userBinding: DatadogContracts6.V2.Integration.MsTeams.Configuration.UserBinding { get }
            var workflowsWebhookHandles: DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.MsTeams.Configuration: HTTP.Interface {}
