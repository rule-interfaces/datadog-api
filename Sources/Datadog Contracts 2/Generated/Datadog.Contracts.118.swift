public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            var lists: DatadogContracts2.V2.Dashboard.Lists { get }
            var shared: DatadogContracts2.V2.Dashboard.Shared { get }
        }
    }
}

extension DatadogContracts2.V2.Dashboard: HTTP.Interface {}
