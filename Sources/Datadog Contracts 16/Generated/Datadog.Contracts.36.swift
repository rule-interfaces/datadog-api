public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts16.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journey: Journey.Interface, Sendable {
        public protocol Interface {
            var funnel: DatadogContracts16.V2.ProductAnalytics.Journey.Funnel { get }
            var list: DatadogContracts16.V2.ProductAnalytics.Journey.List { get }
            var scalar: DatadogContracts16.V2.ProductAnalytics.Journey.Scalar { get }
            var timeseries: DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries { get }
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey: HTTP.Interface {}
