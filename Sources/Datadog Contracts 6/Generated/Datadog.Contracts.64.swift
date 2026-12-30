public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CostByTag: CostByTag.Interface, Sendable {
        public protocol Interface {
            var activeBillingDimensions: DatadogContracts6.V2.CostByTag.ActiveBillingDimensions { get }
            var monthlyCostAttribution: DatadogContracts6.V2.CostByTag.MonthlyCostAttribution { get }
        }
    }
}

extension DatadogContracts6.V2.CostByTag: HTTP.Interface {}
