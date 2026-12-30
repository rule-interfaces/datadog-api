public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipelines: Pipelines.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts5.V2.Ci.Pipelines.Analytics { get }
            var events: DatadogContracts5.V2.Ci.Pipelines.Events { get }
        }
    }
}

extension DatadogContracts5.V2.Ci.Pipelines: HTTP.Interface {}
