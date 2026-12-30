public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts24.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var billableSummary: DatadogContracts24.V1.Usage.BillableSummary { get }
            var hourlyAttribution: DatadogContracts24.V1.Usage.HourlyAttribution { get }
            var logsByIndex: DatadogContracts24.V1.Usage.LogsByIndex { get }
            var monthlyAttribution: DatadogContracts24.V1.Usage.MonthlyAttribution { get }
            var summary: DatadogContracts24.V1.Usage.Summary { get }
            var topAvgMetrics: DatadogContracts24.V1.Usage.TopAvgMetrics { get }
        }
    }
}

extension DatadogContracts24.V1.Usage: HTTP.Interface {}
