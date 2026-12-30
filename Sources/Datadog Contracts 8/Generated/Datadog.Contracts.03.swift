public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var pipelineOrder: DatadogContracts8.V2.Events.Config.PipelineOrder { get }
            var pipelines: DatadogContracts8.V2.Events.Config.Pipelines { get }
        }
    }
}

extension DatadogContracts8.V2.Events.Config: HTTP.Interface {}
