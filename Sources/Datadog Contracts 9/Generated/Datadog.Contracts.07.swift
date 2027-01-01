public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts9.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts9.V2.ProductAnalytics.Analytics.List { get }
            var scalar: DatadogContracts9.V2.ProductAnalytics.Analytics.Scalar { get }
            var timeseries: DatadogContracts9.V2.ProductAnalytics.Analytics.Timeseries { get }
        }
    }
}

extension DatadogContracts9.V2.ProductAnalytics.Analytics: HTTP.Interface {}
