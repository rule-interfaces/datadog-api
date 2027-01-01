public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Statuspages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessPolicies: AccessPolicies.Interface, Sendable {
        public protocol Interface {
            var email: DatadogContracts12.V2.Statuspages.AccessPolicies.Email { get }
        }
    }
}

extension DatadogContracts12.V2.Statuspages.AccessPolicies: HTTP.Interface {}
