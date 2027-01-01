public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var criticalAssets: DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets { get }
            var integrationConfig: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig { get }
            var notificationRules: DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules { get }
            var securityFilters: DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters { get }
            var suppressions: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration: HTTP.Interface {}
