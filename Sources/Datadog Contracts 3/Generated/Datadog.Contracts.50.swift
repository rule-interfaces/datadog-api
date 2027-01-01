public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var pipelineOrder: DatadogContracts3.V2.Events.Config.PipelineOrder { get }
            var pipelines: DatadogContracts3.V2.Events.Config.Pipelines { get }
        }
    }
}

extension DatadogContracts3.V2.Events.Config: HTTP.Interface {}
