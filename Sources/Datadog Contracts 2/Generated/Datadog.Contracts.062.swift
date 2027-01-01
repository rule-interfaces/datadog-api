public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Coverage: Coverage.Interface, Sendable {
        public protocol Interface {
            var scalar: DatadogContracts2.V2.Cost.Commitments.Coverage.Scalar { get }
            var timeseries: DatadogContracts2.V2.Cost.Commitments.Coverage.Timeseries { get }
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.Coverage: HTTP.Interface {}
