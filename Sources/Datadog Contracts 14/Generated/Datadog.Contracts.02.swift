public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Downtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            var byScope: DatadogContracts14.V1.Downtime.Cancel.ByScope { get }
        }
    }
}

extension DatadogContracts14.V1.Downtime.Cancel: HTTP.Interface {}
