public import Datadog_Contracts_13
public import Datadog_Contracts_14
public import Datadog_Contracts_15
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var apiKey: DatadogContracts13.V1.ApiKey { get }
            var applicationKey: DatadogContracts13.V1.ApplicationKey { get }
            var checkRun: DatadogContracts13.V1.CheckRun { get }
            var dashboard: DatadogContracts13.V1.Dashboard { get }
            var distributionPoints: DatadogContracts13.V1.DistributionPoints { get }
            var downtime: DatadogContracts14.V1.Downtime { get }
            var events: DatadogContracts14.V1.Events { get }
            var graph: DatadogContracts14.V1.Graph { get }
            var host: DatadogContracts14.V1.Host { get }
            var hosts: DatadogContracts14.V1.Hosts { get }
            var integration: DatadogContracts14.V1.Integration { get }
            var logsQueries: DatadogContracts14.V1.LogsQueries { get }
            var logs: DatadogContracts14.V1.Logs { get }
            var metrics: DatadogContracts14.V1.Metrics { get }
            var monitor: DatadogContracts14.V1.Monitor { get }
            var notebooks: DatadogContracts14.V1.Notebooks { get }
            var org: DatadogContracts14.V1.Org { get }
            var query: DatadogContracts14.V1.Query { get }
            var search: DatadogContracts14.V1.Search { get }
            var securityAnalytics: DatadogContracts14.V1.SecurityAnalytics { get }
            var series: DatadogContracts14.V1.Series { get }
            var slo: DatadogContracts14.V1.Slo { get }
            var synthetics: DatadogContracts14.V1.Synthetics { get }
            var tags: DatadogContracts15.V1.Tags { get }
            var usage: DatadogContracts15.V1.Usage { get }
            var user: DatadogContracts15.V1.User { get }
            var validate: DatadogContracts15.V1.Validate { get }
            var input: DatadogContracts15.V1.Input { get }
        }
    }
}

extension DatadogContracts.API.V1: HTTP.Interface {}

extension DatadogContracts.API.V1 {
    public typealias ApiKey = DatadogContracts13.V1.ApiKey
}

extension DatadogContracts.API.V1 {
    public typealias ApplicationKey = DatadogContracts13.V1.ApplicationKey
}

extension DatadogContracts.API.V1 {
    public typealias CheckRun = DatadogContracts13.V1.CheckRun
}

extension DatadogContracts.API.V1 {
    public typealias Dashboard = DatadogContracts13.V1.Dashboard
}

extension DatadogContracts.API.V1 {
    public typealias DistributionPoints = DatadogContracts13.V1.DistributionPoints
}

extension DatadogContracts.API.V1 {
    public typealias Downtime = DatadogContracts14.V1.Downtime
}

extension DatadogContracts.API.V1 {
    public typealias Events = DatadogContracts14.V1.Events
}

extension DatadogContracts.API.V1 {
    public typealias Graph = DatadogContracts14.V1.Graph
}

extension DatadogContracts.API.V1 {
    public typealias Host = DatadogContracts14.V1.Host
}

extension DatadogContracts.API.V1 {
    public typealias Hosts = DatadogContracts14.V1.Hosts
}

extension DatadogContracts.API.V1 {
    public typealias Integration = DatadogContracts14.V1.Integration
}

extension DatadogContracts.API.V1 {
    public typealias LogsQueries = DatadogContracts14.V1.LogsQueries
}

extension DatadogContracts.API.V1 {
    public typealias Logs = DatadogContracts14.V1.Logs
}

extension DatadogContracts.API.V1 {
    public typealias Metrics = DatadogContracts14.V1.Metrics
}

extension DatadogContracts.API.V1 {
    public typealias Monitor = DatadogContracts14.V1.Monitor
}

extension DatadogContracts.API.V1 {
    public typealias Notebooks = DatadogContracts14.V1.Notebooks
}

extension DatadogContracts.API.V1 {
    public typealias Org = DatadogContracts14.V1.Org
}

extension DatadogContracts.API.V1 {
    public typealias Query = DatadogContracts14.V1.Query
}

extension DatadogContracts.API.V1 {
    public typealias Search = DatadogContracts14.V1.Search
}

extension DatadogContracts.API.V1 {
    public typealias SecurityAnalytics = DatadogContracts14.V1.SecurityAnalytics
}

extension DatadogContracts.API.V1 {
    public typealias Series = DatadogContracts14.V1.Series
}

extension DatadogContracts.API.V1 {
    public typealias Slo = DatadogContracts14.V1.Slo
}

extension DatadogContracts.API.V1 {
    public typealias Synthetics = DatadogContracts14.V1.Synthetics
}

extension DatadogContracts.API.V1 {
    public typealias Tags = DatadogContracts15.V1.Tags
}

extension DatadogContracts.API.V1 {
    public typealias Usage = DatadogContracts15.V1.Usage
}

extension DatadogContracts.API.V1 {
    public typealias User = DatadogContracts15.V1.User
}

extension DatadogContracts.API.V1 {
    public typealias Validate = DatadogContracts15.V1.Validate
}

extension DatadogContracts.API.V1 {
    public typealias Input = DatadogContracts15.V1.Input
}
