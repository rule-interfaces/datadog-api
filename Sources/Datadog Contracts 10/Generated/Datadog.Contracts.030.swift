public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var insight: DatadogContracts10.V2.Rum.Query.Insight { get }
            var timeseries: DatadogContracts10.V2.Rum.Query.Timeseries { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Query: HTTP.Interface {}
