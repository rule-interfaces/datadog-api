public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntraId: EntraId.Interface, Sendable {
        public protocol Interface {
            var azureAppRegistrations: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId.AzureAppRegistrations { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId: HTTP.Interface {}
