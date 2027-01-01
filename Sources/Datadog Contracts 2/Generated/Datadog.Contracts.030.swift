public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudSecurityManagement: CloudSecurityManagement.Interface, Sendable {
        public protocol Interface {
            var customFrameworks: DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks { get }
            var resourceFilters: DatadogContracts2.V2.CloudSecurityManagement.ResourceFilters { get }
        }
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement: HTTP.Interface {}
