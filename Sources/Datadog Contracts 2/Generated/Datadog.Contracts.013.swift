public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts2.V2.Ci.Pipelines.Analytics { get }
            var events: DatadogContracts2.V2.Ci.Pipelines.Events { get }
        }
    }
}

extension DatadogContracts2.V2.Ci.Pipelines: HTTP.Interface {}
