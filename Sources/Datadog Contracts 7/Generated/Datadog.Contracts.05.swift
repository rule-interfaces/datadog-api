public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var manual: DatadogContracts7.V2.Dashboard.Lists.Manual { get }
        }
    }
}

extension DatadogContracts7.V2.Dashboard.Lists: HTTP.Interface {}
