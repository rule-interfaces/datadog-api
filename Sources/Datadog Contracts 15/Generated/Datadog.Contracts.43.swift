public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ObsPipelines: ObsPipelines.Interface, Sendable {
        public protocol Interface {
            var pipelines: DatadogContracts15.V2.ObsPipelines.Pipelines { get }
        }
    }
}

extension DatadogContracts15.V2.ObsPipelines: HTTP.Interface {}
