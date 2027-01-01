public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Apm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var metrics: DatadogContracts1.V2.Apm.Config.Metrics { get }
            var retentionFilters: DatadogContracts1.V2.Apm.Config.RetentionFilters { get }
            var retentionFiltersExecutionOrder: DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder { get }
        }
    }
}

extension DatadogContracts1.V2.Apm.Config: HTTP.Interface {}
