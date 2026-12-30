public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts16.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts16.V2.ProductAnalytics.Analytics.List { get }
            var scalar: DatadogContracts16.V2.ProductAnalytics.Analytics.Scalar { get }
            var timeseries: DatadogContracts16.V2.ProductAnalytics.Analytics.Timeseries { get }
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Analytics: HTTP.Interface {}
