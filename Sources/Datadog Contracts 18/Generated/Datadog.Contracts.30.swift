public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var insight: DatadogContracts18.V2.Rum.Query.Insight { get }
            var timeseries: DatadogContracts18.V2.Rum.Query.Timeseries { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Query: HTTP.Interface {}
