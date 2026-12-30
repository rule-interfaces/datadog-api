public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts23.V1.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var indexOrder: DatadogContracts23.V1.Logs.Config.IndexOrder { get }
            var indexes: DatadogContracts23.V1.Logs.Config.Indexes { get }
            var pipelineOrder: DatadogContracts23.V1.Logs.Config.PipelineOrder { get }
            var pipelines: DatadogContracts23.V1.Logs.Config.Pipelines { get }
        }
    }
}

extension DatadogContracts23.V1.Logs.Config: HTTP.Interface {}
