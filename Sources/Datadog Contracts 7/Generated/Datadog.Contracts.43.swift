public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var gates: DatadogContracts7.V2.Deployments.Gates { get }
        }
    }
}

extension DatadogContracts7.V2.Deployments: HTTP.Interface {}
