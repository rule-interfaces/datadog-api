public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudSecurityManagement: CloudSecurityManagement.Interface, Sendable {
        public protocol Interface {
            var customFrameworks: DatadogContracts6.V2.CloudSecurityManagement.CustomFrameworks { get }
            var resourceFilters: DatadogContracts6.V2.CloudSecurityManagement.ResourceFilters { get }
        }
    }
}

extension DatadogContracts6.V2.CloudSecurityManagement: HTTP.Interface {}
