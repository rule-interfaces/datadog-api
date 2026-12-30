public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Downtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            var byScope: DatadogContracts22.V1.Downtime.Cancel.ByScope { get }
        }
    }
}

extension DatadogContracts22.V1.Downtime.Cancel: HTTP.Interface {}
