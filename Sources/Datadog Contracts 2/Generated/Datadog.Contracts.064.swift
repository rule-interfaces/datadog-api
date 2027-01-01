public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnDemandHotSpots: OnDemandHotSpots.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar { get }
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots: HTTP.Interface {}
