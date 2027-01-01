public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var gates: DatadogContracts3.V2.Deployments.Gates { get }
        }
    }
}

extension DatadogContracts3.V2.Deployments: HTTP.Interface {}
