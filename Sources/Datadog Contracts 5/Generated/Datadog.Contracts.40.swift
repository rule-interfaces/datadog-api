public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestOptimization: TestOptimization.Interface, Sendable {
        public protocol Interface {
            var settings: DatadogContracts5.V2.Ci.TestOptimization.Settings { get }
        }
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization: HTTP.Interface {}
