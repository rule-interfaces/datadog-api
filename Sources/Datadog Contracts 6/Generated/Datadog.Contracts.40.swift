public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Savings: Savings.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts6.V2.Cost.Commitments.Savings.Scalar { get }
            var timeseries: DatadogContracts6.V2.Cost.Commitments.Savings.Timeseries { get }
        }
    }
}

extension DatadogContracts6.V2.Cost.Commitments.Savings: HTTP.Interface {}
