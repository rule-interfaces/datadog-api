public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AzureAppRegistrations: AzureAppRegistrations.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/integration_config/entra_id/azure_app_registrations"
    }
}
