public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retention: Retention.Interface, Sendable {
        public protocol Interface {
            var grid: DatadogContracts9.V2.ProductAnalytics.Retention.Grid { get }
            var list: DatadogContracts9.V2.ProductAnalytics.Retention.List { get }
            var scalar: DatadogContracts9.V2.ProductAnalytics.Retention.Scalar { get }
            var timeseries: DatadogContracts9.V2.ProductAnalytics.Retention.Timeseries { get }
        }
    }
}

extension DatadogContracts9.V2.ProductAnalytics.Retention: HTTP.Interface {}
