public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboards: Dashboards.Interface, Sendable {
        public protocol Interface {
            var usage: DatadogContracts7.V2.Dashboards.Usage { get }
        }
    }
}

extension DatadogContracts7.V2.Dashboards: HTTP.Interface {}
