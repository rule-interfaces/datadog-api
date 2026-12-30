public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Servicenow: Servicenow.Interface, Sendable {
        public protocol Interface {
            var assignmentGroups: DatadogContracts12.V2.Integration.Servicenow.AssignmentGroups { get }
            var businessServices: DatadogContracts12.V2.Integration.Servicenow.BusinessServices { get }
            var handles: DatadogContracts12.V2.Integration.Servicenow.Handles { get }
            var instances: DatadogContracts12.V2.Integration.Servicenow.Instances { get }
            var users: DatadogContracts12.V2.Integration.Servicenow.Users { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Servicenow: HTTP.Interface {}
