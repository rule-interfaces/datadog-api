public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityMonitoring: SecurityMonitoring.Interface, Sendable {
        public protocol Interface {
            var batchMigrations: DatadogContracts11.V2.SecurityMonitoring.BatchMigrations { get }
            var cloudWorkloadSecurity: DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity { get }
            var configuration: DatadogContracts11.V2.SecurityMonitoring.Configuration { get }
            var contentPacks: DatadogContracts11.V2.SecurityMonitoring.ContentPacks { get }
            var datasets: DatadogContracts11.V2.SecurityMonitoring.Datasets { get }
            var entityContext: DatadogContracts11.V2.SecurityMonitoring.EntityContext { get }
            var events: DatadogContracts11.V2.SecurityMonitoring.Events { get }
            var rules: DatadogContracts11.V2.SecurityMonitoring.Rules { get }
            var sampleLogGeneration: DatadogContracts11.V2.SecurityMonitoring.SampleLogGeneration { get }
            var securityAgent: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent { get }
            var signalGrouping: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping { get }
            var signals: DatadogContracts11.V2.SecurityMonitoring.Signals { get }
            var terraform: DatadogContracts11.V2.SecurityMonitoring.Terraform { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring: HTTP.Interface {}
