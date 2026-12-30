public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rum: Rum.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts18.V2.Rum.Analytics { get }
            var applications: DatadogContracts18.V2.Rum.Applications { get }
            var config: DatadogContracts18.V2.Rum.Config { get }
            var events: DatadogContracts18.V2.Rum.Events { get }
            var operations: DatadogContracts18.V2.Rum.Operations { get }
            var query: DatadogContracts18.V2.Rum.Query { get }
            var recover: DatadogContracts18.V2.Rum.Recover { get }
            var replay: DatadogContracts18.V2.Rum.Replay { get }
        }
    }
}

extension DatadogContracts18.V2.Rum: HTTP.Interface {}
