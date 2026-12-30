public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gpu: Gpu.Interface, Sendable {
        public protocol Interface {
            var benchmarks: DatadogContracts10.V2.Gpu.Benchmarks { get }
        }
    }
}

extension DatadogContracts10.V2.Gpu: HTTP.Interface {}
