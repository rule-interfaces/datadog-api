public import Datadog_Contracts_22
public import Datadog_Contracts_23
public import Datadog_Contracts_24
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var apiKey: DatadogContracts22.V1.ApiKey { get }
            var applicationKey: DatadogContracts22.V1.ApplicationKey { get }
            var checkRun: DatadogContracts22.V1.CheckRun { get }
            var dashboard: DatadogContracts22.V1.Dashboard { get }
            var distributionPoints: DatadogContracts22.V1.DistributionPoints { get }
            var downtime: DatadogContracts22.V1.Downtime { get }
            var events: DatadogContracts22.V1.Events { get }
            var graph: DatadogContracts22.V1.Graph { get }
            var host: DatadogContracts22.V1.Host { get }
            var hosts: DatadogContracts22.V1.Hosts { get }
            var integration: DatadogContracts22.V1.Integration { get }
            var logsQueries: DatadogContracts22.V1.LogsQueries { get }
            var logs: DatadogContracts23.V1.Logs { get }
            var metrics: DatadogContracts23.V1.Metrics { get }
            var monitor: DatadogContracts23.V1.Monitor { get }
            var notebooks: DatadogContracts23.V1.Notebooks { get }
            var org: DatadogContracts23.V1.Org { get }
            var query: DatadogContracts23.V1.Query { get }
            var search: DatadogContracts23.V1.Search { get }
            var securityAnalytics: DatadogContracts23.V1.SecurityAnalytics { get }
            var series: DatadogContracts23.V1.Series { get }
            var slo: DatadogContracts23.V1.Slo { get }
            var synthetics: DatadogContracts23.V1.Synthetics { get }
            var tags: DatadogContracts24.V1.Tags { get }
            var usage: DatadogContracts24.V1.Usage { get }
            var user: DatadogContracts24.V1.User { get }
            var validate: DatadogContracts24.V1.Validate { get }
            var input: DatadogContracts24.V1.Input { get }
        }
    }
}

extension DatadogContracts.API.V1: HTTP.Interface {}

extension DatadogContracts.API.V1 {
    public typealias ApiKey = DatadogContracts22.V1.ApiKey
}

extension DatadogContracts.API.V1 {
    public typealias ApplicationKey = DatadogContracts22.V1.ApplicationKey
}

extension DatadogContracts.API.V1 {
    public typealias CheckRun = DatadogContracts22.V1.CheckRun
}

extension DatadogContracts.API.V1 {
    public typealias Dashboard = DatadogContracts22.V1.Dashboard
}

extension DatadogContracts.API.V1 {
    public typealias DistributionPoints = DatadogContracts22.V1.DistributionPoints
}

extension DatadogContracts.API.V1 {
    public typealias Downtime = DatadogContracts22.V1.Downtime
}

extension DatadogContracts.API.V1 {
    public typealias Events = DatadogContracts22.V1.Events
}

extension DatadogContracts.API.V1 {
    public typealias Graph = DatadogContracts22.V1.Graph
}

extension DatadogContracts.API.V1 {
    public typealias Host = DatadogContracts22.V1.Host
}

extension DatadogContracts.API.V1 {
    public typealias Hosts = DatadogContracts22.V1.Hosts
}

extension DatadogContracts.API.V1 {
    public typealias Integration = DatadogContracts22.V1.Integration
}

extension DatadogContracts.API.V1 {
    public typealias LogsQueries = DatadogContracts22.V1.LogsQueries
}

extension DatadogContracts.API.V1 {
    public typealias Logs = DatadogContracts23.V1.Logs
}

extension DatadogContracts.API.V1 {
    public typealias Metrics = DatadogContracts23.V1.Metrics
}

extension DatadogContracts.API.V1 {
    public typealias Monitor = DatadogContracts23.V1.Monitor
}

extension DatadogContracts.API.V1 {
    public typealias Notebooks = DatadogContracts23.V1.Notebooks
}

extension DatadogContracts.API.V1 {
    public typealias Org = DatadogContracts23.V1.Org
}

extension DatadogContracts.API.V1 {
    public typealias Query = DatadogContracts23.V1.Query
}

extension DatadogContracts.API.V1 {
    public typealias Search = DatadogContracts23.V1.Search
}

extension DatadogContracts.API.V1 {
    public typealias SecurityAnalytics = DatadogContracts23.V1.SecurityAnalytics
}

extension DatadogContracts.API.V1 {
    public typealias Series = DatadogContracts23.V1.Series
}

extension DatadogContracts.API.V1 {
    public typealias Slo = DatadogContracts23.V1.Slo
}

extension DatadogContracts.API.V1 {
    public typealias Synthetics = DatadogContracts23.V1.Synthetics
}

extension DatadogContracts.API.V1 {
    public typealias Tags = DatadogContracts24.V1.Tags
}

extension DatadogContracts.API.V1 {
    public typealias Usage = DatadogContracts24.V1.Usage
}

extension DatadogContracts.API.V1 {
    public typealias User = DatadogContracts24.V1.User
}

extension DatadogContracts.API.V1 {
    public typealias Validate = DatadogContracts24.V1.Validate
}

extension DatadogContracts.API.V1 {
    public typealias Input = DatadogContracts24.V1.Input
}
