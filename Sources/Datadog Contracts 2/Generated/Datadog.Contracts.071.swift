public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commitments: Commitments.Interface, Sendable {
        public protocol Interface {
            var commitmentList: DatadogContracts2.V2.Cost.Commitments.CommitmentList { get }
            var coverage: DatadogContracts2.V2.Cost.Commitments.Coverage { get }
            var onDemandHotSpots: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots { get }
            var savings: DatadogContracts2.V2.Cost.Commitments.Savings { get }
            var utilization: DatadogContracts2.V2.Cost.Commitments.Utilization { get }
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments: HTTP.Interface {}
