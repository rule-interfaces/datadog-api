public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dora: Dora.Interface, Sendable {
        public protocol Interface {
            var deployment: DatadogContracts3.V2.Dora.Deployment { get }
            var deployments: DatadogContracts3.V2.Dora.Deployments { get }
            var failure: DatadogContracts3.V2.Dora.Failure { get }
            var failures: DatadogContracts3.V2.Dora.Failures { get }
            var incident: DatadogContracts3.V2.Dora.Incident { get }
        }
    }
}

extension DatadogContracts3.V2.Dora: HTTP.Interface {}
