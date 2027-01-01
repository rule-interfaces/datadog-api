public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Savings: Savings.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts2.V2.Cost.Commitments.Savings.Scalar { get }
            var timeseries: DatadogContracts2.V2.Cost.Commitments.Savings.Timeseries { get }
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.Savings: HTTP.Interface {}
