public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ObsPipelines: ObsPipelines.Interface, Sendable {
        public protocol Interface {
            var pipelines: DatadogContracts8.V2.ObsPipelines.Pipelines { get }
        }
    }
}

extension DatadogContracts8.V2.ObsPipelines: HTTP.Interface {}
