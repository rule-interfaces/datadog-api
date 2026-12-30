public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnDemandHotSpots: OnDemandHotSpots.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots.Scalar { get }
        }
    }
}

extension DatadogContracts6.V2.Cost.Commitments.OnDemandHotSpots: HTTP.Interface {}
