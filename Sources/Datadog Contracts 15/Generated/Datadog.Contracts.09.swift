public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var billableSummary: DatadogContracts15.V1.Usage.BillableSummary { get }
            var hourlyAttribution: DatadogContracts15.V1.Usage.HourlyAttribution { get }
            var logsByIndex: DatadogContracts15.V1.Usage.LogsByIndex { get }
            var monthlyAttribution: DatadogContracts15.V1.Usage.MonthlyAttribution { get }
            var summary: DatadogContracts15.V1.Usage.Summary { get }
            var topAvgMetrics: DatadogContracts15.V1.Usage.TopAvgMetrics { get }
        }
    }
}

extension DatadogContracts15.V1.Usage: HTTP.Interface {}
