public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var archiveOrder: DatadogContracts7.V2.Logs.Config.ArchiveOrder { get }
            var archives: DatadogContracts7.V2.Logs.Config.Archives { get }
            var customDestinations: DatadogContracts7.V2.Logs.Config.CustomDestinations { get }
            var metrics: DatadogContracts7.V2.Logs.Config.Metrics { get }
            var restrictionQueries: DatadogContracts7.V2.Logs.Config.RestrictionQueries { get }
        }
    }
}

extension DatadogContracts7.V2.Logs.Config: HTTP.Interface {}
