public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var admin: DatadogContracts21.V2.Usage.Admin { get }
            var billingDimensionMapping: DatadogContracts21.V2.Usage.BillingDimensionMapping { get }
            var costByOrg: DatadogContracts21.V2.Usage.CostByOrg { get }
            var estimatedCost: DatadogContracts21.V2.Usage.EstimatedCost { get }
            var historicalCost: DatadogContracts21.V2.Usage.HistoricalCost { get }
            var hourlyUsage: DatadogContracts21.V2.Usage.HourlyUsage { get }
            var monthlyResources: DatadogContracts21.V2.Usage.MonthlyResources { get }
            var projectedCost: DatadogContracts21.V2.Usage.ProjectedCost { get }
            var quotas: DatadogContracts21.V2.Usage.Quotas { get }
            var summary: DatadogContracts21.V2.Usage.Summary { get }
            var temporaryGrantRequests: DatadogContracts21.V2.Usage.TemporaryGrantRequests { get }
            var usageAttributionTypes: DatadogContracts21.V2.Usage.UsageAttributionTypes { get }
        }
    }
}

extension DatadogContracts21.V2.Usage: HTTP.Interface {}
