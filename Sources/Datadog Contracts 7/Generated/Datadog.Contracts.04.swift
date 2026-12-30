public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.Dashboard.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manual: Manual.Interface, Sendable {
        public protocol Interface {
            var dashboards: DatadogContracts7.V2.Dashboard.Lists.Manual.Dashboards { get }
        }
    }
}

extension DatadogContracts7.V2.Dashboard.Lists.Manual: HTTP.Interface {}
