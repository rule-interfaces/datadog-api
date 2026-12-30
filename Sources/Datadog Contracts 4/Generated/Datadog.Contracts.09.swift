public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts4.V2.Apm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var metrics: DatadogContracts4.V2.Apm.Config.Metrics { get }
            var retentionFilters: DatadogContracts4.V2.Apm.Config.RetentionFilters { get }
            var retentionFiltersExecutionOrder: DatadogContracts4.V2.Apm.Config.RetentionFiltersExecutionOrder { get }
        }
    }
}

extension DatadogContracts4.V2.Apm.Config: HTTP.Interface {}
