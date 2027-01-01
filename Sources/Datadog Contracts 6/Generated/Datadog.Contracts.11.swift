public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var services: DatadogContracts6.V2.Integration.Aws.Logs.Services { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Aws.Logs: HTTP.Interface {}
