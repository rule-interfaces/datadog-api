public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journey: Journey.Interface, Sendable {
        public protocol Interface {
            var funnel: DatadogContracts9.V2.ProductAnalytics.Journey.Funnel { get }
            var list: DatadogContracts9.V2.ProductAnalytics.Journey.List { get }
            var scalar: DatadogContracts9.V2.ProductAnalytics.Journey.Scalar { get }
            var timeseries: DatadogContracts9.V2.ProductAnalytics.Journey.Timeseries { get }
        }
    }
}

extension DatadogContracts9.V2.ProductAnalytics.Journey: HTTP.Interface {}
