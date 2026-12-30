public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dora: Dora.Interface, Sendable {
        public protocol Interface {
            var deployment: DatadogContracts7.V2.Dora.Deployment { get }
            var deployments: DatadogContracts7.V2.Dora.Deployments { get }
            var failure: DatadogContracts7.V2.Dora.Failure { get }
            var failures: DatadogContracts7.V2.Dora.Failures { get }
            var incident: DatadogContracts7.V2.Dora.Incident { get }
        }
    }
}

extension DatadogContracts7.V2.Dora: HTTP.Interface {}
