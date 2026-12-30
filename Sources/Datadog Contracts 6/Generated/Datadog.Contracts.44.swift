public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commitments: Commitments.Interface, Sendable {
        public protocol Interface {
            var commitmentList: DatadogContracts6.V2.Cost.Commitments.CommitmentList { get }
            var coverage: DatadogContracts6.V2.Cost.Commitments.Coverage { get }
            var onDemandHotSpots: DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots { get }
            var savings: DatadogContracts6.V2.Cost.Commitments.Savings { get }
            var utilization: DatadogContracts6.V2.Cost.Commitments.Utilization { get }
        }
    }
}

extension DatadogContracts6.V2.Cost.Commitments: HTTP.Interface {}
