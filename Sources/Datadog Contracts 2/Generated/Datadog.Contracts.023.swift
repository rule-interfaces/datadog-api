public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ci: Ci.Interface, Sendable {
        public protocol Interface {
            var github: DatadogContracts2.V2.Ci.Github { get }
            var pipeline: DatadogContracts2.V2.Ci.Pipeline { get }
            var pipelines: DatadogContracts2.V2.Ci.Pipelines { get }
            var testOptimization: DatadogContracts2.V2.Ci.TestOptimization { get }
            var tests: DatadogContracts2.V2.Ci.Tests { get }
        }
    }
}

extension DatadogContracts2.V2.Ci: HTTP.Interface {}
