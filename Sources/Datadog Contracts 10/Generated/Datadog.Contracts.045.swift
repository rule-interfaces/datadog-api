public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rum: Rum.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts10.V2.Rum.Analytics { get }
            var applications: DatadogContracts10.V2.Rum.Applications { get }
            var config: DatadogContracts10.V2.Rum.Config { get }
            var events: DatadogContracts10.V2.Rum.Events { get }
            var operations: DatadogContracts10.V2.Rum.Operations { get }
            var query: DatadogContracts10.V2.Rum.Query { get }
            var recover: DatadogContracts10.V2.Rum.Recover { get }
            var replay: DatadogContracts10.V2.Rum.Replay { get }
        }
    }
}

extension DatadogContracts10.V2.Rum: HTTP.Interface {}
