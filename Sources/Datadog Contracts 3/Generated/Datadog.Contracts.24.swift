public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gates: Gates.Interface, Sendable {
        public protocol Interface {
            var evaluation: DatadogContracts3.V2.Deployments.Gates.Evaluation { get }
        }
    }
}

extension DatadogContracts3.V2.Deployments.Gates: HTTP.Interface {}
