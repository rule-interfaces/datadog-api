public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var criticalAssets: DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets { get }
            var integrationConfig: DatadogContracts2.V2.SecurityMonitoring.Configuration.IntegrationConfig { get }
            var notificationRules: DatadogContracts2.V2.SecurityMonitoring.Configuration.NotificationRules { get }
            var securityFilters: DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters { get }
            var suppressions: DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions { get }
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Configuration: HTTP.Interface {}
