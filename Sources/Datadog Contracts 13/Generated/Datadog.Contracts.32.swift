public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var admin: DatadogContracts13.V2.Usage.Admin { get }
            var billingDimensionMapping: DatadogContracts13.V2.Usage.BillingDimensionMapping { get }
            var costByOrg: DatadogContracts13.V2.Usage.CostByOrg { get }
            var estimatedCost: DatadogContracts13.V2.Usage.EstimatedCost { get }
            var historicalCost: DatadogContracts13.V2.Usage.HistoricalCost { get }
            var hourlyUsage: DatadogContracts13.V2.Usage.HourlyUsage { get }
            var monthlyResources: DatadogContracts13.V2.Usage.MonthlyResources { get }
            var projectedCost: DatadogContracts13.V2.Usage.ProjectedCost { get }
            var quotas: DatadogContracts13.V2.Usage.Quotas { get }
            var summary: DatadogContracts13.V2.Usage.Summary { get }
            var temporaryGrantRequests: DatadogContracts13.V2.Usage.TemporaryGrantRequests { get }
            var usageAttributionTypes: DatadogContracts13.V2.Usage.UsageAttributionTypes { get }
        }
    }
}

extension DatadogContracts13.V2.Usage: HTTP.Interface {}
