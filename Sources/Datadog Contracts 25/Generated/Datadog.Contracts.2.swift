public import Datadog_Contracts_2
public import Datadog_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts25.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityMonitoring: SecurityMonitoring.Interface, Sendable {
        public protocol Interface {
            var batchMigrations: DatadogContracts2.V2.SecurityMonitoring.BatchMigrations { get }
            var cloudWorkloadSecurity: DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity { get }
            var configuration: DatadogContracts2.V2.SecurityMonitoring.Configuration { get }
            var contentPacks: DatadogContracts2.V2.SecurityMonitoring.ContentPacks { get }
            var datasets: DatadogContracts2.V2.SecurityMonitoring.Datasets { get }
            var entityContext: DatadogContracts2.V2.SecurityMonitoring.EntityContext { get }
            var events: DatadogContracts2.V2.SecurityMonitoring.Events { get }
            var rules: DatadogContracts2.V2.SecurityMonitoring.Rules { get }
            var sampleLogGeneration: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration { get }
            var securityAgent: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent { get }
            var signalGrouping: DatadogContracts3.V2.SecurityMonitoring.SignalGrouping { get }
            var signals: DatadogContracts3.V2.SecurityMonitoring.Signals { get }
            var terraform: DatadogContracts3.V2.SecurityMonitoring.Terraform { get }
        }
    }
}

extension DatadogContracts25.V2.SecurityMonitoring: HTTP.Interface {}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias BatchMigrations = DatadogContracts2.V2.SecurityMonitoring.BatchMigrations
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias CloudWorkloadSecurity = DatadogContracts2.V2.SecurityMonitoring.CloudWorkloadSecurity
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Configuration = DatadogContracts2.V2.SecurityMonitoring.Configuration
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias ContentPacks = DatadogContracts2.V2.SecurityMonitoring.ContentPacks
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Datasets = DatadogContracts2.V2.SecurityMonitoring.Datasets
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias EntityContext = DatadogContracts2.V2.SecurityMonitoring.EntityContext
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Events = DatadogContracts2.V2.SecurityMonitoring.Events
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Rules = DatadogContracts2.V2.SecurityMonitoring.Rules
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias SampleLogGeneration = DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias SecurityAgent = DatadogContracts3.V2.SecurityMonitoring.SecurityAgent
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias SignalGrouping = DatadogContracts3.V2.SecurityMonitoring.SignalGrouping
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Signals = DatadogContracts3.V2.SecurityMonitoring.Signals
}

extension DatadogContracts25.V2.SecurityMonitoring {
    public typealias Terraform = DatadogContracts3.V2.SecurityMonitoring.Terraform
}
