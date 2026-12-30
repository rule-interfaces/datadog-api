public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts22.V1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var manual: DatadogContracts22.V1.Dashboard.Lists.Manual { get }
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Lists: HTTP.Interface {}
