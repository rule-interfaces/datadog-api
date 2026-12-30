public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts16.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retention: Retention.Interface, Sendable {
        public protocol Interface {
            var grid: DatadogContracts16.V2.ProductAnalytics.Retention.Grid { get }
            var list: DatadogContracts16.V2.ProductAnalytics.Retention.List { get }
            var scalar: DatadogContracts16.V2.ProductAnalytics.Retention.Scalar { get }
            var timeseries: DatadogContracts16.V2.ProductAnalytics.Retention.Timeseries { get }
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Retention: HTTP.Interface {}
